package AdminServer;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import weka.classifiers.Classifier;
import weka.core.Instance;
import weka.core.DenseInstance;
import weka.core.Instances;
import weka.core.converters.ConverterUtils.DataSource;
import weka.core.SerializationHelper;

import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import Controller.TrainModel;

public class ChatServer extends HttpServlet {

    private Classifier model;
    private Instances dataStructure;
    private final HashMap<String, String> newClassResponses = new HashMap<>();

    @Override
    public void init() throws ServletException {
        try {
            ServletContext context = getServletContext();

            String arffPath = "C:/Users/T&T Center/eclipse-workspace/WebCki/src/main/webapp/Dataset/data.arff";
            String modelPath = "C:/Users/T&T Center/eclipse-workspace/WebCki/src/main/webapp/Dataset/model.model";
            // Kiểm tra xem mô hình đã tồn tại hay chưa
            if (!new File(modelPath).exists()) {
                System.out.println("Model does not exist. Training model...");
                String result = TrainModel.trainAndSaveModel(arffPath, modelPath);
                System.out.println(result);
            }

            // Đọc mô hình từ file
            model = (Classifier) SerializationHelper.read(modelPath);

            // Nạp dữ liệu từ file ARFF
            DataSource source = new DataSource(arffPath);
            dataStructure = source.getDataSet();

            // Đặt chỉ số lớp
            dataStructure.setClassIndex(dataStructure.numAttributes() - 1);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Error initializing ChatServer", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String userQuestion = request.getParameter("message");

            // Kiểm tra nếu câu hỏi trống
            if (userQuestion == null || userQuestion.trim().isEmpty()) {
                request.setAttribute("answer", "Sorry, no question provided. Please try again.");
            } else {
                String answer = processQuestion(userQuestion);
                request.setAttribute("answer", answer);
            }

            // Chuyển tiếp đến trang Chatbot.jsp để hiển thị kết quả
            request.getRequestDispatcher("/Chatbot.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("answer", "An error occurred while processing your request.");
            request.getRequestDispatcher("/Chatbot.jsp").forward(request, response);
        }
    }

    private String processQuestion(String question) throws Exception {
        // Chuyển câu hỏi thành mảng đặc trưng
        double[] features = extractFeaturesFromQuestion(question);

        // Tạo instance với đặc trưng
        Instance instance = new DenseInstance(1.0, features);
        instance.setDataset(dataStructure);

        // Dự đoán lớp
        double predictedClassIndex = model.classifyInstance(instance);

        // Lấy tên lớp từ chỉ số dự đoán
        String predictedClass = dataStructure.classAttribute().value((int) predictedClassIndex);

        // Trả về câu trả lời dựa trên lớp dự đoán
        return getResponseForClass(predictedClass, question);
    }

    private double[] extractFeaturesFromQuestion(String question) {
        double[] features = new double[dataStructure.numAttributes() - 1];

        // Đặc trưng 1: Độ dài câu hỏi
        features[0] = question.length();

        // Đặc trưng 2: Số lượng từ trong câu hỏi
        features[1] = question.split("\\s+").length;

        // Đặc trưng 3, 4, 5: Từ khóa (Premier League, Database, Other League)
        features[2] = question.toLowerCase().contains("premier league") ? 1 : 0;
        features[3] = question.toLowerCase().contains("database") ? 1 : 0;
        features[4] = question.toLowerCase().contains("league") && !question.toLowerCase().contains("premier league") ? 1 : 0;

        return features;
    }

    private String getResponseForClass(String predictedClass, String question) {
        switch (predictedClass) {
            case "Premier_League":
                return "Your question seems related to the Premier League. Here's some information.";
            case "Database":
                return "Your question seems related to databases. Here are some details.";
            case "Other_League":
                return "Your question seems related to other leagues. Let's discuss that.";
            default:
                // Xử lý lớp mới chưa được nhận diện
                return handleNewClass(question);
        }
    }

    private String handleNewClass(String question) {
        // Ghi nhận câu hỏi cho lớp mới
        newClassResponses.put(question, "New class detected. Please provide more details.");

        // Trả về yêu cầu cung cấp thêm thông tin
        return "This is a new type of question. Could you provide more information for me to learn?";
    }
}
