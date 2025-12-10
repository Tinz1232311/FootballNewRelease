package Controller;

import weka.classifiers.trees.J48;
import weka.core.Instances;
import weka.core.converters.ConverterUtils.DataSource;
import weka.core.SerializationHelper;
import java.io.File;

public class TrainModel {
    public static String trainAndSaveModel(String arffPath, String modelPath) {
        try {
            // Kiểm tra file .arff có tồn tại hay không
            File file = new File(arffPath);
            if (!file.exists()) {
                return "File not found: " + arffPath;
            }

            // Nạp dữ liệu
            DataSource source = new DataSource(arffPath);
            Instances data = source.getDataSet();
            if (data == null) {
                return "Data is null or cannot be loaded.";
            }

            // Đặt thuộc tính lớp
            data.setClassIndex(data.numAttributes() - 1);

            // Khởi tạo mô hình J48
            J48 model = new J48();
            model.buildClassifier(data); // Huấn luyện mô hình

            // In ra mô hình đã huấn luyện để kiểm tra
            System.out.println("Model built: " + model);

            // Lưu mô hình bằng phương thức SerializationHelper
            SerializationHelper.write(modelPath, model);

            return "Model training and saving complete: " + modelPath;
        } catch (Exception e) {
            e.printStackTrace();
            return "Error: " + e.getMessage();
        }
    }
}
