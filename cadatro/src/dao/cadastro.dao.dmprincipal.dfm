object dmPrincipal: TdmPrincipal
  OnCreate = DataModuleCreate
  Height = 575
  Width = 581
  object fdcConector: TFDConnection
    Params.Strings = (
      
        'Database=D:\projetos\EMPRESAS_TESTES\VISTO_SISTEMAS\cadatro\bin\' +
        'DataBase\db.fdb'
      'User_Name=SYSDBA'
      'Password=masterkey'
      'DriverID=FB')
    Connected = True
    LoginPrompt = False
    Left = 56
    Top = 24
  end
  object physDriverFireBird: TFDPhysFBDriverLink
    VendorHome = 'D:\projetos\EMPRESAS_TESTES\VISTO_SISTEMAS\cadatro'
    VendorLib = 'fbclient.dll'
    Left = 192
    Top = 24
  end
  object qryPessoa: TFDQuery
    CachedUpdates = True
    Connection = fdcConector
    SQL.Strings = (
      'SELECT * FROM PESSOA')
    Left = 56
    Top = 112
    object qryPessoaID: TIntegerField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object qryPessoaNOME: TStringField
      FieldName = 'NOME'
      Origin = 'NOME'
      Required = True
      Size = 100
    end
    object qryPessoaSOBRENOME: TStringField
      FieldName = 'SOBRENOME'
      Origin = 'SOBRENOME'
      Size = 100
    end
    object qryPessoaIDADE: TIntegerField
      FieldName = 'IDADE'
      Origin = 'IDADE'
    end
    object qryPessoaEMAIL: TStringField
      FieldName = 'EMAIL'
      Origin = 'EMAIL'
      Size = 100
    end
    object qryPessoaTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Origin = 'TELEFONE'
    end
    object qryPessoaENDERECO: TStringField
      FieldName = 'ENDERECO'
      Origin = 'ENDERECO'
      Size = 200
    end
    object qryPessoaCIDADE: TStringField
      FieldName = 'CIDADE'
      Origin = 'CIDADE'
      Size = 50
    end
    object qryPessoaUF: TStringField
      FieldName = 'UF'
      Origin = 'UF'
      Size = 2
    end
    object qryPessoaCEP: TStringField
      FieldName = 'CEP'
      Origin = 'CEP'
      Size = 10
    end
    object qryPessoaFOTO: TBlobField
      FieldName = 'FOTO'
      Origin = 'FOTO'
    end
  end
  object dsPessoa: TDataSource
    DataSet = qryPessoa
    Left = 192
    Top = 112
  end
end
