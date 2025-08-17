SCENE_DIR="../storage/data/360_v2"
RESULT_DIR="results/benchmark_triangle_v1"
SCENE_LIST="garden bicycle stump bonsai counter kitchen room"
CAP_MAX=1000000
ITERATION=30000
EXTRA_FLAGS=""

for SCENE in $SCENE_LIST;
do
    if [ "$SCENE" = "bonsai" ] || [ "$SCENE" = "counter" ] || [ "$SCENE" = "kitchen" ] || [ "$SCENE" = "room" ]; then
        DATA_FACTOR=2
    else
        DATA_FACTOR=4
        EXTRA_FLAGS="--outdoor"
    fi
    echo "Running $SCENE"
        python train.py -s $SCENE_DIR/$SCENE --max_shapes $CAP_MAX -m $RESULT_DIR/$SCENE --eval -r $DATA_FACTOR --iterations $ITERATION $EXTRA_FLAGS
        python render.py --iteration $ITERATION -s $SCENE_DIR/$SCENE -m $RESULT_DIR/$SCENE --eval --skip_train -r $DATA_FACTOR
        python metrics.py -m $RESULT_DIR/$SCENE
done

