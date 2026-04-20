package com.employee.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.employee.model.Employee;

/**
 * EmployeeDAO - Data Access Object
 * Handles all JDBC operations for the Employee entity.
 * Implements CRUD (Create, Read, Update, Delete) operations.
 */
public class EmployeeDAO {

    // JDBC connection parameters - update these for your MySQL setup
    private static final String JDBC_URL      = "jdbc:mysql://localhost:3306/employee_db?useSSL=false&allowPublicKeyRetrieval=true";
    private static final String JDBC_USERNAME = "root";
    private static final String JDBC_PASSWORD = "";  // Change this to your MySQL password

    // SQL Queries
    private static final String INSERT_EMPLOYEE =
            "INSERT INTO employee (first_name, last_name, email, phone, department, designation, salary, date_joined, address) "
            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String SELECT_EMPLOYEE_BY_ID =
            "SELECT * FROM employee WHERE id = ?";

    private static final String SELECT_ALL_EMPLOYEES =
            "SELECT * FROM employee ORDER BY id DESC";

    private static final String UPDATE_EMPLOYEE =
            "UPDATE employee SET first_name=?, last_name=?, email=?, phone=?, department=?, designation=?, salary=?, date_joined=?, address=? WHERE id=?";

    private static final String DELETE_EMPLOYEE =
            "DELETE FROM employee WHERE id = ?";

    /**
     * Establishes a connection to the MySQL database.
     */
    protected Connection getConnection() {
        Connection connection = null;
        try {
            // Load the MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Establish the connection
            connection = DriverManager.getConnection(JDBC_URL, JDBC_USERNAME, JDBC_PASSWORD);
        } catch (ClassNotFoundException e) {
            System.err.println("MySQL JDBC Driver not found!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("Connection to database failed!");
            e.printStackTrace();
        }
        return connection;
    }

    /**
     * INSERT - Register a new employee into the database.
     */
    public void insertEmployee(Employee employee) throws SQLException {
        Connection connection = null;
        PreparedStatement preparedStatement = null;
        try {
            connection = getConnection();
            preparedStatement = connection.prepareStatement(INSERT_EMPLOYEE);
            preparedStatement.setString(1, employee.getFirstName());
            preparedStatement.setString(2, employee.getLastName());
            preparedStatement.setString(3, employee.getEmail());
            preparedStatement.setString(4, employee.getPhone());
            preparedStatement.setString(5, employee.getDepartment());
            preparedStatement.setString(6, employee.getDesignation());
            preparedStatement.setDouble(7, employee.getSalary());
            preparedStatement.setString(8, employee.getDateJoined());
            preparedStatement.setString(9, employee.getAddress());
            preparedStatement.executeUpdate();
        } finally {
            if (preparedStatement != null) preparedStatement.close();
            if (connection != null) connection.close();
        }
    }

    /**
     * SELECT - Retrieve a single employee by their ID.
     */
    public Employee selectEmployee(int id) throws SQLException {
        Employee employee = null;
        Connection connection = null;
        PreparedStatement preparedStatement = null;
        ResultSet resultSet = null;
        try {
            connection = getConnection();
            preparedStatement = connection.prepareStatement(SELECT_EMPLOYEE_BY_ID);
            preparedStatement.setInt(1, id);
            resultSet = preparedStatement.executeQuery();

            if (resultSet.next()) {
                employee = extractEmployeeFromResultSet(resultSet);
            }
        } finally {
            if (resultSet != null) resultSet.close();
            if (preparedStatement != null) preparedStatement.close();
            if (connection != null) connection.close();
        }
        return employee;
    }

    /**
     * SELECT ALL - Retrieve the list of all employees.
     */
    public List<Employee> selectAllEmployees() throws SQLException {
        List<Employee> employees = new ArrayList<>();
        Connection connection = null;
        PreparedStatement preparedStatement = null;
        ResultSet resultSet = null;
        try {
            connection = getConnection();
            preparedStatement = connection.prepareStatement(SELECT_ALL_EMPLOYEES);
            resultSet = preparedStatement.executeQuery();

            while (resultSet.next()) {
                employees.add(extractEmployeeFromResultSet(resultSet));
            }
        } finally {
            if (resultSet != null) resultSet.close();
            if (preparedStatement != null) preparedStatement.close();
            if (connection != null) connection.close();
        }
        return employees;
    }

    /**
     * UPDATE - Update an existing employee's details.
     */
    public boolean updateEmployee(Employee employee) throws SQLException {
        boolean rowUpdated = false;
        Connection connection = null;
        PreparedStatement preparedStatement = null;
        try {
            connection = getConnection();
            preparedStatement = connection.prepareStatement(UPDATE_EMPLOYEE);
            preparedStatement.setString(1, employee.getFirstName());
            preparedStatement.setString(2, employee.getLastName());
            preparedStatement.setString(3, employee.getEmail());
            preparedStatement.setString(4, employee.getPhone());
            preparedStatement.setString(5, employee.getDepartment());
            preparedStatement.setString(6, employee.getDesignation());
            preparedStatement.setDouble(7, employee.getSalary());
            preparedStatement.setString(8, employee.getDateJoined());
            preparedStatement.setString(9, employee.getAddress());
            preparedStatement.setInt(10, employee.getId());
            rowUpdated = preparedStatement.executeUpdate() > 0;
        } finally {
            if (preparedStatement != null) preparedStatement.close();
            if (connection != null) connection.close();
        }
        return rowUpdated;
    }

    /**
     * DELETE - Remove an employee from the database.
     */
    public boolean deleteEmployee(int id) throws SQLException {
        boolean rowDeleted = false;
        Connection connection = null;
        PreparedStatement preparedStatement = null;
        try {
            connection = getConnection();
            preparedStatement = connection.prepareStatement(DELETE_EMPLOYEE);
            preparedStatement.setInt(1, id);
            rowDeleted = preparedStatement.executeUpdate() > 0;
        } finally {
            if (preparedStatement != null) preparedStatement.close();
            if (connection != null) connection.close();
        }
        return rowDeleted;
    }

    /**
     * Helper method to extract Employee object from ResultSet.
     */
    private Employee extractEmployeeFromResultSet(ResultSet rs) throws SQLException {
        int id = rs.getInt("id");
        String firstName = rs.getString("first_name");
        String lastName = rs.getString("last_name");
        String email = rs.getString("email");
        String phone = rs.getString("phone");
        String department = rs.getString("department");
        String designation = rs.getString("designation");
        double salary = rs.getDouble("salary");
        String dateJoined = rs.getString("date_joined");
        String address = rs.getString("address");

        return new Employee(id, firstName, lastName, email, phone, department, designation, salary, dateJoined, address);
    }
}
