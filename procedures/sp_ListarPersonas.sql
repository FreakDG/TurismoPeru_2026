CREATE OR ALTER PROCEDURE ADJG.sp_ListarPersonas
AS
BEGIN
    Select id_persona, tipo_persona,nombres, apaterno,amaterno, estado
    From ADJG.persona
END
GO
