const mongoose = require('mongoose');

const employeeSchema = new mongoose.Schema({
    employee_id: {
        type: String,
    },
    employee_name:{
        type: String,
        
    },
    employee_email: {
        type: String
    },
});

const employeeModel = mongoose.model('Employee', employeeSchema);

module.exports = employeeModel;