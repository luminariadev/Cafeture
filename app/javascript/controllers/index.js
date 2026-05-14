import { application } from "controllers/application"
import PosController from "controllers/pos_controller"
import PrintController from "controllers/print_controller"

application.register("pos", PosController)
application.register("print", PrintController)

