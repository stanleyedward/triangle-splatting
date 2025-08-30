SCENE_DIR="../storage/data/nerf_synthetic/"
RESULT_DIR="results/benchmark_triangle_v1/synthetic"
SCENE_LIST="ship"
# SCENE_LIST="chair drums ficus hotdog lego materials mic ship"
CAP_MAX=1000000
ITERATION=30000

for SCENE in $SCENE_LIST;
do
    echo "Running $SCENE"
        python train.py -s $SCENE_DIR/$SCENE --max_shapes $CAP_MAX -m $RESULT_DIR/$SCENE --eval --iterations $ITERATION 
        python render.py --iteration $ITERATION -s $SCENE_DIR/$SCENE -m $RESULT_DIR/$SCENE --eval --skip_train 
        python metrics.py -m $RESULT_DIR/$SCENE
done

