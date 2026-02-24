Feature: Cadastro de Cliente

  Scenario: Realizar um cadastro com sucesso
    Given que o cliente acessa o portal
    And acessa a página de cadastro
    When informa nome, CPF, e-mail e telefone válidos
    And aceita os termos de uso
    Then o sistema deve criar o cadastro do cliente
    And deve gerar um ID único
    And deve enviar e-mail de confirmação

  Scenario: Tentativa novo cadastro com CPF existente
    Given que já existe um cliente cadastrado com o CPF informado
    When um novo cadastro é realizado com o mesmo CPF
    Then o sistema deve impedir o cadastro
    And deve exibir a mensagem "CPF já cadastrado"


Feature: Publicação de Imóveis

  Scenario: Publicar imóvel com sucesso
    Given que a imobiliária está autenticada
    When ela informa endereço, valor, metragem e documentação válida
    Then o sistema deve publicar o imóvel
    And disponibilizá-lo para busca no portal

  Scenario: Publicação com documentação incompleta
    Given que a imobiliária está autenticada
    When tenta publicar um imóvel sem matrícula válida
    Then o sistema deve bloquear a publicação
    And informar que a documentação é obrigatória


Feature: Busca de Imóveis

  Scenario: Cliente realiza busca por cidade e faixa de preço
    Given que existem imóveis cadastrados na cidade de São Paulo
    When o cliente busca por imóveis na cidade de São Paulo até R$ 800.000
    Then o sistema deve listar apenas os imóveis que atendem aos filtros selecionados










Feature: Envio de Proposta de Compra

  Scenario: Cliente envia proposta válida
    Given que o cliente está autenticado
    And selecionou um imóvel disponível
    When informa o valor da proposta e condições de pagamento
    Then o sistema deve registrar a proposta
    And alterar o status do imóvel para "Em negociação"
    And notificar a imobiliária

  Scenario: Dois clientes enviam proposta simultaneamente
    Given que o imóvel está disponível
    When dois clientes enviam proposta ao mesmo tempo
    Then o sistema deve garantir consistência transacional
    And registrar as propostas corretamente
    And manter apenas uma proposta como "Aceita"

Feature: Integração Bancária

  Scenario: Simulação de financiamento aprovada
    Given que o cliente possui renda compatível
    When o sistema envia os dados para o banco parceiro
    Then o banco retorna status "Pré-aprovado"
    And o sistema deve atualizar o status da proposta

Feature: Assinatura de Contrato

  Scenario: Assinatura digital com sucesso
    Given que a proposta foi aprovada pelo banco
    When cliente e imobiliária realizam assinatura digital
    Then o contrato deve ser registrado como "Assinado"
    And o imóvel deve ser marcado como "Vendido"

Feature: Performance em Alto Volume

  Scenario: Sistema suporta múltiplas buscas simultâneas
    Given que 10.000 usuários acessam simultaneamente
    When realizam busca de imóveis
    Then o tempo de resposta médio deve ser inferior a 2 segundos
    And o sistema não deve apresentar erro 5xx
