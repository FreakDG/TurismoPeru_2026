CREATE OR ALTER PROCEDURE ADJG.sp_ListarClientes
AS
BEGIN
    Select p.id_persona, p.tipo_persona,nombres, apaterno,amaterno, estado
    From ADJG.persona p
    inner join ADJG.cliente c
    on p.id_persona = c.id_persona
END
GO
