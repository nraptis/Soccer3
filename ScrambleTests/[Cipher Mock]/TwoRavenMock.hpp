#ifndef TwoRavenMock_hpp
#define TwoRavenMock_hpp

#include "TwoCrowMock.hpp"

class TwoRavenMock : public TwoCrowMock {
public:
    TwoRavenMock(Shift pShiftA, Shift pShiftB, const std::uint8_t *pMaterial);

    // The caller owns at least pLength bytes of material, separate from the destination.
    const std::uint8_t *mMaterial;

    bool SealData(const std::uint8_t *pSource,
                  std::uint8_t *pWorker,
                  std::uint8_t *pDestination,
                  std::size_t pLength) const override;

    bool UnsealData(const std::uint8_t *pSource,
                    std::uint8_t *pWorker,
                    std::uint8_t *pDestination,
                    std::size_t pLength) const override;
};

#endif /* TwoRavenMock_hpp */
