// TEMPLATE — handler.go
// TODO: replace <ENTITY_NAME_PASCAL>, <entity_name_snake>.

package http

import (
	"net/http"

	"go-gin-clean/internal/delivery/http/response"
	"go-gin-clean/internal/model"
	"go-gin-clean/internal/usecase"
	appErrors "go-gin-clean/pkg/errors"

	"github.com/gin-gonic/gin"
	"github.com/google/uuid"
)

type <ENTITY_NAME_PASCAL>Handler struct {
	useCase *usecase.<ENTITY_NAME_PASCAL>UseCase
}

func New<ENTITY_NAME_PASCAL>Handler(u *usecase.<ENTITY_NAME_PASCAL>UseCase) *<ENTITY_NAME_PASCAL>Handler {
	return &<ENTITY_NAME_PASCAL>Handler{useCase: u}
}

// Create godoc
// @Summary     Create <entity_name_snake>
// @Tags        admin-<entity_name_snake>s
// @Accept      json
// @Produce     json
// @Security    BearerAuth
// @Param       body body model.Create<ENTITY_NAME_PASCAL>Request true " "
// @Success     201 {object} response.APIResponse{data=model.<ENTITY_NAME_PASCAL>Response}
// @Failure     400 {object} response.APIResponse
// @Failure     401 {object} response.APIResponse
// @Failure     403 {object} response.APIResponse
// @Router      /admin/<entity_name_snake>s [post]
func (h *<ENTITY_NAME_PASCAL>Handler) Create(c *gin.Context) {
	var req model.Create<ENTITY_NAME_PASCAL>Request
	if err := c.ShouldBindJSON(&req); err != nil {
		response.Error(c, http.StatusBadRequest, "Input tidak valid", err.Error())
		return
	}

	creatorID, _ := uuid.Parse(c.GetString("user_id"))

	res, err := h.useCase.Create(c.Request.Context(), req, creatorID)
	if err != nil {
		if mapAndRespond(c, err) {
			return
		}
		response.Error(c, http.StatusInternalServerError, "Terjadi kesalahan", err.Error())
		return
	}
	response.Success(c, http.StatusCreated, "Berhasil", res)
}

// GetByID godoc
// @Summary     Get <entity_name_snake> detail
// @Tags        admin-<entity_name_snake>s
// @Produce     json
// @Security    BearerAuth
// @Param       id path string true "UUID"
// @Success     200 {object} response.APIResponse{data=model.<ENTITY_NAME_PASCAL>Response}
// @Router      /admin/<entity_name_snake>s/{id} [get]
func (h *<ENTITY_NAME_PASCAL>Handler) GetByID(c *gin.Context) {
	id, err := uuid.Parse(c.Param("id"))
	if err != nil {
		response.Error(c, http.StatusBadRequest, "ID tidak valid", err.Error())
		return
	}
	res, err := h.useCase.GetByID(c.Request.Context(), id)
	if err != nil {
		if mapAndRespond(c, err) {
			return
		}
		response.Error(c, http.StatusInternalServerError, "Terjadi kesalahan", err.Error())
		return
	}
	response.Success(c, http.StatusOK, "Berhasil", res)
}

// mapAndRespond maps known domain errors to HTTP status; returns true if handled.
func mapAndRespond(c *gin.Context, err error) bool {
	switch {
	case err == appErrors.Err<ENTITY_NAME_PASCAL>NotFound:
		response.Error(c, http.StatusNotFound, "Tidak ditemukan", err.Error())
		return true
	case err == appErrors.ErrInvalidInput:
		response.Error(c, http.StatusBadRequest, "Input tidak valid", err.Error())
		return true
	}
	return false
}
