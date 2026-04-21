// TEMPLATE — entity.go
// TODO: replace <ENTITY_NAME_PASCAL>, <entity_name_snake>, <TABLE_NAME_PLURAL>.
// Reference: a mature entity file from your backend as a style guide.

package entity

import (
	"time"

	"github.com/google/uuid"
)

// <ENTITY_NAME_PASCAL>Status represents the lifecycle state of a <entity_name_snake>.
type <ENTITY_NAME_PASCAL>Status string

const (
	<ENTITY_NAME_PASCAL>StatusDraft     <ENTITY_NAME_PASCAL>Status = "draft"
	<ENTITY_NAME_PASCAL>StatusPublished <ENTITY_NAME_PASCAL>Status = "published"
	<ENTITY_NAME_PASCAL>StatusArchived  <ENTITY_NAME_PASCAL>Status = "archived"
)

func (s <ENTITY_NAME_PASCAL>Status) IsValid() bool {
	switch s {
	case <ENTITY_NAME_PASCAL>StatusDraft, <ENTITY_NAME_PASCAL>StatusPublished, <ENTITY_NAME_PASCAL>StatusArchived:
		return true
	default:
		return false
	}
}

// <ENTITY_NAME_PASCAL> maps to table `<TABLE_NAME_PLURAL>`.
type <ENTITY_NAME_PASCAL> struct {
	ID uuid.UUID `gorm:"type:uuid;primaryKey;default:gen_random_uuid();column:id"`

	// TODO: domain fields
	Code   string                   `gorm:"type:varchar(30);uniqueIndex;not null;column:code"`
	Name   string                   `gorm:"type:varchar(500);not null"`
	Status <ENTITY_NAME_PASCAL>Status `gorm:"type:varchar(30);not null;default:'draft'"`

	// Foreign keys — example:
	// UserID uuid.UUID `gorm:"type:uuid;not null;index;column:user_id"`
	// User   *User     `gorm:"foreignKey:UserID;references:ID"`

	// Audit fields (soft delete via custom flags, NOT gorm.DeletedAt)
	CreatedAt time.Time  `gorm:"not null;default:CURRENT_TIMESTAMP"`
	UpdatedAt time.Time  `gorm:"not null;default:CURRENT_TIMESTAMP"`
	DeletedAt *time.Time `gorm:"column:deleted_at"`
	IsDeleted bool       `gorm:"not null;default:false;column:is_deleted"`

	// Optional creator tracking
	CreatedBy *uuid.UUID `gorm:"type:uuid;column:created_by"`
}

// TableName overrides gorm's default pluralisation if needed.
func (<ENTITY_NAME_PASCAL>) TableName() string {
	return "<TABLE_NAME_PLURAL>"
}

// Domain methods — put state transitions here, not in usecase.
func (e *<ENTITY_NAME_PASCAL>) Publish() {
	e.Status = <ENTITY_NAME_PASCAL>StatusPublished
	e.UpdatedAt = time.Now()
}

func (e *<ENTITY_NAME_PASCAL>) Unpublish() {
	e.Status = <ENTITY_NAME_PASCAL>StatusDraft
	e.UpdatedAt = time.Now()
}

func (e *<ENTITY_NAME_PASCAL>) SoftDelete() {
	now := time.Now()
	e.DeletedAt = &now
	e.IsDeleted = true
}

func (e *<ENTITY_NAME_PASCAL>) Restore() {
	e.DeletedAt = nil
	e.IsDeleted = false
}
