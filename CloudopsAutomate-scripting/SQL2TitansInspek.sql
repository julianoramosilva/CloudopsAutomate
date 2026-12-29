-- Estrutura de Suporte
CREATE TABLE IF NOT EXISTS addresses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    zip_code VARCHAR(10),
    street VARCHAR(255),
    neighborhood VARCHAR(100),
    city VARCHAR(100),
    state CHAR(2)
);

CREATE TABLE IF NOT EXISTS contacts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(150),
    phone VARCHAR(20)
);

-- Entidades Principais
CREATE TABLE IF NOT EXISTS customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    tax_id VARCHAR(20) UNIQUE, -- CPF ou CNPJ
    address_id INT,
    contact_id INT,
    FOREIGN KEY (address_id) REFERENCES addresses(id),
    FOREIGN KEY (contact_id) REFERENCES contacts(id)
);

-- Tabela de Vistorias (Titans-Inspek Core)
CREATE TABLE IF NOT EXISTS inspections (
    uuid CHAR(36) PRIMARY KEY,
    inspection_date DATETIME,
    object_id INT,
    status ENUM('pending', 'in_progress', 'completed', 'cancelled', 'rejected') DEFAULT 'pending',
    customer_id INT,
    inspector_id INT,
    insurance_company_id INT,
    report_mongo_id VARCHAR(24), -- Referência para o MongoDB
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);