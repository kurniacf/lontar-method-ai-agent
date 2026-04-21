# Chain: Backend Feature Development

> Sequence: Entity → Migration → Repository → UseCase → Handler → Route → Swagger → Test

## Prerequisites
```
Read: ai-agent/context/tech-stack.md
Read: ai-agent/context/api-map.md
```

## Step 1: ENTITY
```
File: <backend-folder>/internal/entity/[name].go

Pattern:
  type EntityName struct {
    ID          uuid.UUID  `gorm:"type:uuid;primary_key;default:uuid_generate_v4()"`
    Code        string     `gorm:"uniqueIndex;not null"`
    // ... fields
    CreatedAt   time.Time
    UpdatedAt   time.Time
    IsDeleted   bool       `gorm:"default:false"`
    DeletedAt   *time.Time
  }

  func (e *EntityName) TableName() string { return "entity_names" }

Notes:
  - UUID primary keys (uuid.UUID)
  - Soft delete: IsDeleted + DeletedAt (NOT gorm.DeletedAt)
  - JSONB fields: use datatypes.JSON
  - Code format: [PREFIX][DDMMYY][TYPE][SEQUENCE]
```

## Step 2: MIGRATION
```
Create: make migrate-create NAME=create_[table_name]

File: <backend-folder>/migrations/[N]_create_[table_name].up.sql
  CREATE TABLE IF NOT EXISTS [table_name] (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    ...columns...,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW(),
    is_deleted BOOLEAN DEFAULT FALSE,
    deleted_at TIMESTAMP
  );

File: <backend-folder>/migrations/[N]_create_[table_name].down.sql
  DROP TABLE IF EXISTS [table_name];

Run: make migrate-up
Verify: make migrate-version
```

## Step 3: REPOSITORY
```
File: <backend-folder>/internal/repository/[name]_repository.go

Interface:
  type [Name]Repository interface {
    Create(entity *entity.[Name]) error
    GetByID(id uuid.UUID) (*entity.[Name], error)
    List(params model.ListRequest) ([]entity.[Name], int64, error)
    Update(id uuid.UUID, updates map[string]interface{}) error
    SoftDelete(id uuid.UUID) error
  }

Implementation:
  type [name]Repository struct { db *gorm.DB }

Notes:
  - Always filter: WHERE is_deleted = false
  - Use map[string]interface{} for Update (GORM zero-value issue)
  - Preload relations where needed
  - Pagination: Offset((page-1)*limit).Limit(limit)
```

## Step 4: USE CASE
```
File: <backend-folder>/internal/usecase/[name]_usecase.go

Interface:
  type [Name]UseCase interface {
    Create(req model.Create[Name]Request) (*entity.[Name], error)
    GetByID(id uuid.UUID) (*entity.[Name], error)
    List(req model.List[Name]Request) ([]entity.[Name], int64, error)
    Update(id uuid.UUID, req model.Update[Name]Request) (*entity.[Name], error)
    Delete(id uuid.UUID) error
  }

Notes:
  - Business logic lives here (validation, authorization, side effects)
  - Call repository methods
  - Generate codes using sequence service
  - Publish events to RabbitMQ if needed
```

## Step 5: HANDLER
```
File: <backend-folder>/internal/delivery/http/handler/[name]_handler.go

Pattern:
  // @Summary Create [Name]
  // @Tags [Name]
  // @Security BearerAuth
  // @Accept json
  // @Produce json
  // @Param body body model.Create[Name]Request true "Request body"
  // @Success 201 {object} response.ApiResponse{data=entity.[Name]}
  // @Router /api/[path] [post]
  func (h *[Name]Handler) Create(c *gin.Context) {
    var req model.Create[Name]Request
    if err := c.ShouldBindJSON(&req); err != nil { ... }
    result, err := h.useCase.Create(req)
    if err != nil { ... }
    response.Success(c, http.StatusCreated, "Created successfully", result)
  }
```

## Step 6: ROUTE
```
File: <backend-folder>/internal/delivery/http/route/route.go

Add routes under appropriate group:
  admin := v1.Group("/admin")
  admin.Use(middleware.RequireAuth(), middleware.RequireMinHierarchy(80))
  {
    admin.GET("/[resources]", handler.List)
    admin.POST("/[resources]", handler.Create)
    admin.GET("/[resources]/:id", handler.GetByID)
    admin.PUT("/[resources]/:id", handler.Update)
    admin.DELETE("/[resources]/:id", handler.Delete)
  }
```

## Step 7: DI CONTAINER
```
File: <backend-folder>/internal/infrastructure/container.go

Add:
  1. Repository initialization
  2. UseCase initialization (inject repo)
  3. Handler initialization (inject usecase)
  4. Export handler for route registration
```

## Step 8: SWAGGER + VERIFY
```
Run: make swagger
Run: make dev
Test: curl or Swagger UI (localhost:3000/swagger/index.html)

Verify:
  - [ ] make swagger succeeds
  - [ ] go build ./... succeeds
  - [ ] make test passes
  - [ ] Swagger UI shows new endpoints
  - [ ] curl returns expected responses
  - [ ] Auth middleware works (401 without token)
  - [ ] RBAC middleware works (403 without permission)
```
