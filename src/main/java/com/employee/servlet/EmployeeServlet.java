package com.employee.servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.employee.dao.EmployeeDAO;
import com.employee.model.Employee;

/**
 * EmployeeServlet - Controller Servlet
 * Handles all HTTP requests related to Employee operations.
 * Uses URL pattern-based action dispatching.
 *
 * URL Mappings:
 *   /new          -> Show registration form
 *   /insert       -> Insert a new employee
 *   /list         -> List all employees
 *   /edit?id=x    -> Show edit form for employee x
 *   /update       -> Update employee details
 *   /delete?id=x  -> Delete employee x
 */
@WebServlet("/")
public class EmployeeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private EmployeeDAO employeeDAO;

    /**
     * Initialize the DAO when the servlet is first loaded.
     */
    @Override
    public void init() {
        employeeDAO = new EmployeeDAO();
    }

    /**
     * Handle GET requests - display pages and process simple actions.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getServletPath();

        try {
            switch (action) {
                case "/new":
                    showNewForm(request, response);
                    break;
                case "/insert":
                    insertEmployee(request, response);
                    break;
                case "/delete":
                    deleteEmployee(request, response);
                    break;
                case "/edit":
                    showEditForm(request, response);
                    break;
                case "/update":
                    updateEmployee(request, response);
                    break;
                case "/list":
                    listEmployees(request, response);
                    break;
                default:
                    listEmployees(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    /**
     * Handle POST requests - forward to doGet for processing.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    /**
     * Display the employee list page.
     */
    private void listEmployees(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<Employee> listEmployee = employeeDAO.selectAllEmployees();
        request.setAttribute("listEmployee", listEmployee);
        RequestDispatcher dispatcher = request.getRequestDispatcher("employee-list.jsp");
        dispatcher.forward(request, response);
    }

    /**
     * Show the registration (new employee) form.
     */
    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("employee-form.jsp");
        dispatcher.forward(request, response);
    }

    /**
     * Show the edit form pre-filled with existing employee data.
     */
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Employee existingEmployee = employeeDAO.selectEmployee(id);
        RequestDispatcher dispatcher = request.getRequestDispatcher("employee-form.jsp");
        request.setAttribute("employee", existingEmployee);
        dispatcher.forward(request, response);
    }

    /**
     * Insert a new employee into the database.
     */
    private void insertEmployee(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String firstName   = request.getParameter("firstName");
        String lastName    = request.getParameter("lastName");
        String email       = request.getParameter("email");
        String phone       = request.getParameter("phone");
        String department  = request.getParameter("department");
        String designation = request.getParameter("designation");
        double salary      = Double.parseDouble(request.getParameter("salary"));
        String dateJoined  = request.getParameter("dateJoined");
        String address     = request.getParameter("address");

        Employee newEmployee = new Employee(firstName, lastName, email, phone,
                department, designation, salary, dateJoined, address);
        employeeDAO.insertEmployee(newEmployee);
        response.sendRedirect("list");
    }

    /**
     * Update an existing employee's details.
     */
    private void updateEmployee(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id             = Integer.parseInt(request.getParameter("id"));
        String firstName   = request.getParameter("firstName");
        String lastName    = request.getParameter("lastName");
        String email       = request.getParameter("email");
        String phone       = request.getParameter("phone");
        String department  = request.getParameter("department");
        String designation = request.getParameter("designation");
        double salary      = Double.parseDouble(request.getParameter("salary"));
        String dateJoined  = request.getParameter("dateJoined");
        String address     = request.getParameter("address");

        Employee employee = new Employee(id, firstName, lastName, email, phone,
                department, designation, salary, dateJoined, address);
        employeeDAO.updateEmployee(employee);
        response.sendRedirect("list");
    }

    /**
     * Delete an employee by ID.
     */
    private void deleteEmployee(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        employeeDAO.deleteEmployee(id);
        response.sendRedirect("list");
    }
}
