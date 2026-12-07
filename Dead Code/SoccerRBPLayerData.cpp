#include "SoccerRBPLayerData.hpp"

void SoccerRBPLayerData::ResetForSeed() {
    mSeed.mFreeRotationWordA = 0U;
    mSeed.mFreeRotationWordB = 0U;
    mCipher = {};
}
