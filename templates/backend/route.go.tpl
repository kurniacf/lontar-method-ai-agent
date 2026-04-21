// TEMPLATE — snippet to add to internal/delivery/http/route/route.go
// TODO: replace <ENTITY_NAME_PASCAL>, <entity_name_snake>, <perm_module>.

// Inside SetupRoutes, AFTER auth middleware is attached to `admin` group:

// Admin <ENTITY_NAME_PASCAL> (permission-guarded)
adminEntity := admin.Group("/<entity_name_snake>s")
{
	adminEntity.GET("",          middleware.RequirePermission("<perm_module>.view"),   container.<ENTITY_NAME_PASCAL>Handler.List)
	adminEntity.POST("",         middleware.RequirePermission("<perm_module>.create"), container.<ENTITY_NAME_PASCAL>Handler.Create)
	adminEntity.GET("/:id",      middleware.RequirePermission("<perm_module>.view"),   container.<ENTITY_NAME_PASCAL>Handler.GetByID)
	adminEntity.PUT("/:id",      middleware.RequirePermission("<perm_module>.edit"),   container.<ENTITY_NAME_PASCAL>Handler.Update)
	adminEntity.DELETE("/:id",   middleware.RequirePermission("<perm_module>.delete"), container.<ENTITY_NAME_PASCAL>Handler.Delete)
}

// If you need a public route (no auth):
// api.GET("/<entity_name_snake>s/:slug", container.<ENTITY_NAME_PASCAL>Handler.GetPublic)

// Remember:
// 1. Add handler field to Container struct + wire in container.go.
// 2. Run `make swagger` after editing annotations.
// 3. Update rag/chunks/backend/handlers-routes.md via knowledge-writer.
