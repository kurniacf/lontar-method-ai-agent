// TEMPLATE — usecase.go
// TODO: replace <ENTITY_NAME_PASCAL>, <entity_name_snake>.

package usecase

import (
	"context"
	"errors"

	"go-gin-clean/internal/entity"
	"go-gin-clean/internal/model"
	"go-gin-clean/internal/repository"
	appErrors "go-gin-clean/pkg/errors"

	"github.com/google/uuid"
)

type <ENTITY_NAME_PASCAL>UseCase struct {
	repo *repository.<ENTITY_NAME_PASCAL>Repository
	// TODO: add other deps (gateways, other repos).
}

func New<ENTITY_NAME_PASCAL>UseCase(repo *repository.<ENTITY_NAME_PASCAL>Repository) *<ENTITY_NAME_PASCAL>UseCase {
	return &<ENTITY_NAME_PASCAL>UseCase{repo: repo}
}

// Create builds a domain entity, validates, persists, returns a DTO.
func (u *<ENTITY_NAME_PASCAL>UseCase) Create(ctx context.Context, req model.Create<ENTITY_NAME_PASCAL>Request, creatorID uuid.UUID) (*model.<ENTITY_NAME_PASCAL>Response, error) {
	// Validate
	if req.Name == "" {
		return nil, appErrors.ErrInvalidInput
	}

	// Map DTO → entity
	e := &entity.<ENTITY_NAME_PASCAL>{
		Name:      req.Name,
		Status:    entity.<ENTITY_NAME_PASCAL>StatusDraft,
		CreatedBy: &creatorID,
	}

	// Persist
	created, err := u.repo.Create(ctx, e)
	if err != nil {
		return nil, err
	}

	return toResponse(created), nil
}

// GetByID returns a single DTO by UUID.
func (u *<ENTITY_NAME_PASCAL>UseCase) GetByID(ctx context.Context, id uuid.UUID) (*model.<ENTITY_NAME_PASCAL>Response, error) {
	e, err := u.repo.FindByID(ctx, id)
	if err != nil {
		if errors.Is(err, gorm.ErrRecordNotFound) {
			return nil, appErrors.Err<ENTITY_NAME_PASCAL>NotFound
		}
		return nil, err
	}
	return toResponse(e), nil
}

// Update uses map[string]interface{} for GORM zero-value safety.
func (u *<ENTITY_NAME_PASCAL>UseCase) Update(ctx context.Context, id uuid.UUID, req model.Update<ENTITY_NAME_PASCAL>Request) error {
	fields := map[string]interface{}{}
	if req.Name != nil {
		fields["name"] = *req.Name
	}
	if req.Status != nil {
		if !entity.<ENTITY_NAME_PASCAL>Status(*req.Status).IsValid() {
			return appErrors.ErrInvalidInput
		}
		fields["status"] = *req.Status
	}
	if len(fields) == 0 {
		return nil
	}
	return u.repo.UpdateFields(ctx, id, fields)
}

func (u *<ENTITY_NAME_PASCAL>UseCase) Delete(ctx context.Context, id uuid.UUID) error {
	return u.repo.SoftDelete(ctx, id)
}

func toResponse(e *entity.<ENTITY_NAME_PASCAL>) *model.<ENTITY_NAME_PASCAL>Response {
	return &model.<ENTITY_NAME_PASCAL>Response{
		ID:        e.ID.String(),
		Code:      e.Code,
		Name:      e.Name,
		Status:    string(e.Status),
		CreatedAt: e.CreatedAt,
		UpdatedAt: e.UpdatedAt,
	}
}
