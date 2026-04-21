// TEMPLATE — cmd/seed/<entity_name_snake>_seeder.go
// TODO: replace <ENTITY_NAME_PASCAL>, <entity_name_snake>.

package main

import (
	"log"

	"go-gin-clean/internal/entity"

	"gorm.io/gorm"
)

// seed<ENTITY_NAME_PASCAL>s is idempotent — checks for existence before inserting.
func seed<ENTITY_NAME_PASCAL>s(db *gorm.DB) {
	defs := []entity.<ENTITY_NAME_PASCAL>{
		{
			Code:   "<ENTITY_NAME_PASCAL>-SAMPLE-1",
			Name:   "Sample <ENTITY_NAME_PASCAL> 1",
			Status: entity.<ENTITY_NAME_PASCAL>StatusPublished,
		},
		// TODO: add more seed rows
	}

	for _, def := range defs {
		var existing entity.<ENTITY_NAME_PASCAL>
		if err := db.Where("code = ?", def.Code).First(&existing).Error; err == nil {
			// Already exists — skip
			continue
		}
		if err := db.Create(&def).Error; err != nil {
			log.Printf("seed<ENTITY_NAME_PASCAL>s: create %s failed: %v", def.Code, err)
			continue
		}
		log.Printf("seed<ENTITY_NAME_PASCAL>s: created %s", def.Code)
	}
}

// Remember to call seed<ENTITY_NAME_PASCAL>s(db) from cmd/seed/main.go.
