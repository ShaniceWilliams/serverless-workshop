
# Download the original model. Only needed if we don't have the model file already in the file tree.
# wget https://github.com/DataTalksClub/machine-learning-zoomcamp/releases/download/dl-models/clothing-model-new.keras

mkdir models

cp ../clothing-model-new.keras models/clothing-model-new.keras
cp ../convert-saved-model.py models/convert-saved-model.py

docker run -it --rm \
  -v $(pwd)/models:/models \
  agrigorev/tensorflow-onnx-runtime

# The following steps take place within the docker container, however because we linked the volum models to our local models folder, the resulting ONNX format file will be available locally after execution.
python convert-saved-model.py

python -m tf2onnx.convert \
    --saved-model clothing-model-new_savedmodel \
    --opset 13 \
    --output clothing-model-new.onnx

exit

