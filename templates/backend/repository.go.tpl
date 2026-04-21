// TEMPLATE — repository.go
// TODO: replace <ENTITY_NAME_PASCAL>, <entity_name_snake>, <TABLE_NAME_PLURAL>.
// Reference: a mature repository file from your backend as a style guide.

package repository

import (
	"context"

	"go-gin-clean/internal/entity"

	"github.com/google/uuid"
	"gorm.io/gorm"
)

type <ENTITY_NAME_PASCAL>Repository struct {
	db *gorm.DB
}

func New<ENTITY_NAME_PASCAL>Repository(db *gorm.DB) *<ENTITY_NAME_PASCAL>Repository {
	return &<ENTITY_NAME_PASCAL>Repository{db: db}
}

// Create inserts a new row. Use a transaction if you also bump a sequences table.
func (r *<ENTITY_NAME_PASCAL>Repository) Create(ctx context.Context, e *entity.<ENTITY_NAME_PASCAL>) (*entity.<ENTITY_NAME_PASCAL>, error) {
	if err := r.db.WithContext(ctx).Create(e).Error; err != nil {
		return nil, err
	}
	return e, nil
}

// FindByID returns one row by UUID. Add Preloads as needed.
func (r *<ENTITY_NAME_PASCAL>Repository) FindByID(ctx context.Context, id uuid.UUID) (*entity.<ENTITY_NAME_PASCAL>, error) {
	var e entity.<ENTITY_NAME_PASCAL>
	err := r.db.WithContext(ctx).
		Where("id = ? AND is_deleted = ?", id, false).
		First(&e).Error
	if err != nil {
		return nil, err
	}
	return &e, nil
}

// FindAllPaginated returns a page with a matching total.
// Keep filters explicit — do NOT accept raw SQL.
func (r *<ENTITY_NAME_PASCAL>Repository) FindAllPaginated(
	ctx context.Context,
	page, perPage int,
	search, sort, order string,
) ([]entity.<ENTITY_NAME_PASCAL>, int64, error) {
	var items []entity.<ENTITY_NAME_PASCAL>
	var total int64

	q := r.db.WithContext(ctx).Model(&entity.<ENTITY_NAME_PASCAL>{}).
		Where("is_deleted = ?", false)

	if search != "" {
		q = q.Where("name ILIKE ?", "%"+search+"%")
	}

	if err := q.Count(&total).Error; err != nil {
		return nil, 0, err
	}

	if sort == "" {
		sort = "created_at"
	}
	if order == "" {
		order = "desc"
	}

	if err := q.Order(sort + " " + order).
		Offset((page - 1) * perPage).
		Limit(perPage).
		Find(&items).Error; err != nil {
		return nil, 0, err
	}
	return items, total, nil
}

// UpdateFields uses map[string]interface{} so zero-values (false, "", 0) actually update.
// NEVER pass a struct to GORM .Updates() when zero-value might be legitimate.
func (r *<ENTITY_NAME_PASCAL>Repository) UpdateFields(ctx context.Context, id uuid.UUID, fields map[string]interface{}) error {
	return r.db.WithContext(ctx).Model(&entity.<ENTITY_NAME_PASCAL>{}).
		Where("id = ?", id).
		Updates(fields).Error
}

// SoftDelete flips is_deleted + deleted_at. Matches project convention.
func (r *<ENTITY_NAME_PASCAL>Repository) SoftDelete(ctx context.Context, id uuid.UUID) error {
	return r.db.WithContext(ctx).Model(&entity.<ENTITY_NAME_PASCAL>{}).
		Where("id = ?", id).
		Updates(map[string]interface{}{
			"is_deleted": true,
			"deleted_at": gorm.Expr("NOW()"),
		}).Error
}
