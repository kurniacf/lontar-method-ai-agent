# API Map — Endpoint → Handler → UseCase → Repository

Base: `/api` | Auth: Bearer JWT

## Auth

| Endpoint | Handler | UseCase | FE Service |
|----------|---------|---------|------------|
| `POST /auth/login` | UserHandler.Login | UserUseCase.Login | authService.login() |
| `POST /auth/register` | UserHandler.Register | UserUseCase.Register | authService.register() |
| `POST /auth/refresh-token` | UserHandler.RefreshToken | UserUseCase.RefreshToken | authService.refreshToken() |
| `POST /auth/verify-otp` | UserHandler.VerifyOTP | UserUseCase.VerifyOTP | authService.verifyOTP() |
| `POST /auth/resend-otp` | UserHandler.ResendOTP | UserUseCase.ResendOTP | authService.resendOTP() |
| `POST /auth/send-reset-password` | UserHandler.SendResetPassword | UserUseCase.SendResetPassword | authService.sendResetPassword() |
| `POST /auth/reset-password` | UserHandler.ResetPassword | UserUseCase.ResetPassword | authService.resetPassword() |
| `GET /auth/oauth2/:provider` | OauthHandler.Redirect | — | (browser redirect) |
| `POST /auth/oauth2/url` | OauthHandler.GetURL | — | authService.getOAuthURL() |
| `GET /auth/oauth2/:provider/callback` | OauthHandler.Callback | — | (backend redirect) |

## Profile (Auth required)

| Endpoint | Handler | UseCase | FE Service |
|----------|---------|---------|------------|
| `GET /profile` | UserHandler.GetProfile | UserUseCase.GetProfile | authService.getProfile() |
| `PUT /profile` | UserHandler.UpdateProfile | UserUseCase.UpdateProfile | userService.updateMyProfile() |
| `PUT /profile/change-password` | UserHandler.ChangePassword | UserUseCase.ChangePassword | userService.changeMyPassword() |
| `POST /profile/logout` | UserHandler.Logout | UserUseCase.Logout | authService.logout() |
| `GET/PUT /profile/preferences` | UserHandler.Preferences | UserUseCase.Preferences | userService.getPreferences() |
| `POST /profile/avatar` | UserHandler.UploadAvatar | UserUseCase.UploadAvatar | userService.uploadMyAvatar() |
| `GET /profile/sessions` | UserHandler.GetSessions | UserUseCase.GetSessions | userService.getMySessions() |
| `GET /profile/activities` | UserHandler.GetActivities | UserUseCase.GetActivities | userService.getMyActivities() |
| `GET /profile/dashboard` | UserHandler.MemberDashboard | UserUseCase.MemberDashboard | trainingService.getMemberDashboardStats() |

## User Management (Admin, permission-gated)

| Endpoint | Handler | UseCase | FE Service |
|----------|---------|---------|------------|
| `GET /users` | UserHandler.List | UserUseCase.List | userService.getUsers() |
| `GET /users/stats` | UserHandler.Stats | UserUseCase.Stats | userService.getUserStats() |
| `POST /users` | UserHandler.Create | UserUseCase.Create | userService.createUser() |
| `GET /users/:code/detail` | UserHandler.GetDetail | UserUseCase.GetByCode | userService.getUserByCode() |
| `PUT /users/:code/profile` | UserHandler.UpdateProfile | UserUseCase.AdminUpdateProfile | userService.updateUserProfile() |
| `PUT /users/:code/activate` | UserHandler.Activate | UserUseCase.Activate | userService.activateUser() |
| `PUT /users/:code/deactivate` | UserHandler.Deactivate | UserUseCase.Deactivate | userService.deactivateUser() |
| `PUT /users/:code/ban` | UserHandler.Ban | UserUseCase.Ban | userService.banUser() |
| `PUT /users/:code/change-role` | UserHandler.ChangeRole | UserUseCase.ChangeRole | userService.changeUserRole() |
| `DELETE /users/:code` | UserHandler.Delete | UserUseCase.SoftDelete | userService.deleteUser() |
| `POST /users/bulk/*` | UserHandler.Bulk* | UserUseCase.Bulk* | userService.bulk*() |
| `POST /users/export` | UserHandler.Export | UserUseCase.Export | userService.exportUsers() |

## Roles & Permissions (Superadmin)

| Endpoint | Handler | UseCase | FE Service |
|----------|---------|---------|------------|
| `GET /roles` | RoleHandler.List | RoleUseCase.List | userService.getRoles() |
| `GET /roles/:id` | RoleHandler.GetByID | RoleUseCase.GetByID | userService.getRoleById() |
| `PUT /roles/:id` | RoleHandler.Update | RoleUseCase.Update | userService.updateRole() |
| `PUT /roles/:id/permissions` | RoleHandler.AssignPerms | RoleUseCase.AssignPermissions | userService.assignPermissions() |
| `GET /permissions` | RoleHandler.ListPerms | RoleUseCase.ListPermissions | userService.getAllPermissions() |

## Training Management (Admin)

| Endpoint | Handler | UseCase | FE Service |
|----------|---------|---------|------------|
| `GET /admin/trainings` | TrainingHandler.List | TrainingUseCase.List | trainingService.getTrainings() |
| `POST /admin/trainings` | TrainingHandler.Create | TrainingUseCase.Create | trainingService.createTraining() |
| `GET /admin/trainings/:id` | TrainingHandler.GetByID | TrainingUseCase.GetByID | trainingService.getTrainingById() |
| `PUT /admin/trainings/:id` | TrainingHandler.Update | TrainingUseCase.Update | trainingService.updateTraining() |
| `DELETE /admin/trainings/:id` | TrainingHandler.Delete | TrainingUseCase.Delete | trainingService.deleteTraining() |
| `PUT /admin/trainings/:id/publish` | TrainingHandler.Publish | TrainingUseCase.Publish | trainingService.publishTraining() |
| `PUT /admin/trainings/:id/unpublish` | TrainingHandler.Unpublish | TrainingUseCase.Unpublish | trainingService.unpublishTraining() |
| `PUT /admin/trainings/:id/archive` | TrainingHandler.Archive | TrainingUseCase.Archive | trainingService.archiveTraining() |
| `POST /admin/trainings/:id/modules` | TrainingHandler.CreateModule | TrainingUseCase.CreateModule | trainingService.createModule() |
| `PUT /admin/modules/:id` | TrainingHandler.UpdateModule | TrainingUseCase.UpdateModule | trainingService.updateModule() |
| `DELETE /admin/modules/:id` | TrainingHandler.DeleteModule | TrainingUseCase.DeleteModule | trainingService.deleteModule() |
| `POST /admin/modules/:id/sub-modules` | TrainingHandler.CreateSubModule | TrainingUseCase.CreateSubModule | trainingService.createSubModule() |
| `GET /admin/materials/:id` | TrainingHandler.GetMaterial | TrainingUseCase.GetMaterial | trainingService.getMaterialById() |
| `PUT /admin/materials/:id` | TrainingHandler.UpdateMaterial | TrainingUseCase.UpdateMaterial | trainingService.updateMaterial() |
| `POST /admin/materials/upload-*` | TrainingHandler.Upload* | TrainingUseCase.Upload* | trainingService.uploadMaterial*() |

## Categories

| Endpoint | Handler | FE Service |
|----------|---------|------------|
| `GET /admin/training-categories` | TrainingHandler.ListCategories | trainingService.getCategories() |
| `POST /admin/training-categories` | TrainingHandler.CreateCategory | trainingService.createCategory() |
| `PUT /admin/training-categories/:id` | TrainingHandler.UpdateCategory | trainingService.updateCategory() |
| `DELETE /admin/training-categories/:id` | TrainingHandler.DeleteCategory | trainingService.deleteCategory() |

## Public Training

| Endpoint | Handler | FE Service |
|----------|---------|------------|
| `GET /trainings` | TrainingHandler.PublicList | trainingService.getPublicTrainings() |
| `GET /trainings/:slug` | TrainingHandler.PublicGetBySlug | trainingService.getPublicTrainingBySlug() |

## Submissions

| Endpoint | Handler | FE Service |
|----------|---------|------------|
| `GET /admin/material-submissions` | TrainingHandler.ListSubmissions | trainingService.getSubmissions() |
| `PUT /admin/material-submissions/:id/approve` | TrainingHandler.Approve | trainingService.approveSubmission() |
| `PUT /admin/material-submissions/:id/reject` | TrainingHandler.Reject | trainingService.rejectSubmission() |
| `GET /instructor/material-submissions` | TrainingHandler.MySubmissions | trainingService.getMySubmissions() |
| `POST /instructor/material-submissions` | TrainingHandler.CreateSubmission | trainingService.createMySubmission() |

## Marketplace — Cart

| Endpoint | Handler | FE Service |
|----------|---------|------------|
| `GET /cart` | CartHandler.Get | marketplaceService.getCart() |
| `POST /cart/items` | CartHandler.AddItem | marketplaceService.addToCart() |
| `DELETE /cart/items` | CartHandler.RemoveItem | marketplaceService.removeFromCart() |
| `DELETE /cart` | CartHandler.Clear | marketplaceService.clearCart() |

## Marketplace — Orders

| Endpoint | Handler | FE Service |
|----------|---------|------------|
| `POST /orders` | OrderHandler.Checkout | marketplaceService.checkout() |
| `GET /orders` | OrderHandler.MyOrders | marketplaceService.getMyOrders() |
| `GET /orders/:id` | OrderHandler.GetByID | marketplaceService.getMyOrderById() |
| `POST /orders/:id/payment-proof` | OrderHandler.UploadProof | marketplaceService.uploadPaymentProof() |
| `PUT /orders/:id/cancel` | OrderHandler.Cancel | marketplaceService.cancelMyOrder() |
| `GET /admin/orders` | OrderHandler.AdminList | marketplaceService.getAllOrders() |
| `PUT /admin/orders/:id/verify` | OrderHandler.Verify | marketplaceService.verifyPayment() |

## Marketplace — Enrollments

| Endpoint | Handler | FE Service |
|----------|---------|------------|
| `GET /enrollments` | EnrollmentHandler.MyList | marketplaceService.getMyEnrollments() |
| `POST /enrollments/free` | EnrollmentHandler.EnrollFree | marketplaceService.enrollFree() |
| `GET /enrollments/check/:trainingId` | EnrollmentHandler.Check | marketplaceService.checkEnrollment() |
| `GET /enrollments/:id` | EnrollmentHandler.GetByID | marketplaceService.getMyEnrollmentById() |
| `GET /admin/enrollments` | EnrollmentHandler.AdminList | marketplaceService.getAllEnrollments() |
| `POST /admin/enrollments` | EnrollmentHandler.AdminCreate | marketplaceService.adminCreateEnrollment() |

## Payment Settings

| Endpoint | Handler | FE Service |
|----------|---------|------------|
| `GET /payment-settings` | PaymentSettingHandler.PublicList | marketplaceService.getPaymentSettings() |
| `GET /admin/payment-settings` | PaymentSettingHandler.AdminList | marketplaceService.getAllPaymentSettings() |
| `POST /admin/payment-settings` | PaymentSettingHandler.Create | marketplaceService.createPaymentSetting() |
| `PUT /admin/payment-settings/:id` | PaymentSettingHandler.Update | marketplaceService.updatePaymentSetting() |
| `DELETE /admin/payment-settings/:id` | PaymentSettingHandler.Delete | marketplaceService.deletePaymentSetting() |

## Dashboard Stats

| Endpoint | FE Hook |
|----------|---------|
| `GET /admin/dashboard/stats` | `useAdminDashboardStats()` |
| `GET /instructor/dashboard/stats` | `useInstructorDashboardStats()` |
| `GET /profile/dashboard` | `useMemberDashboardStats()` |

## Progress

| Endpoint | FE Hook |
|----------|---------|
| `PUT /materials/:materialId/progress` | `useUpdateProgress()` |
