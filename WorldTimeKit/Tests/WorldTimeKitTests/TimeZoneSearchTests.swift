import Foundation
import Testing
@testable import WorldTimeKit

struct TimeZoneSearchTests {
    let english = Locale(identifier: "en_US")
    let winter = Date(timeIntervalSince1970: 1_768_435_200)
    let summer = Date(timeIntervalSince1970: 1_784_073_600)

    @Test func anAbbreviationFindsItsTimeZoneFirst() {
        let first = TimeZoneSearch.places(matching: "pst", locale: english).first
        #expect(first?.timeZoneIdentifier == "America/Los_Angeles")
        #expect(first?.name == "Pacific Time")
    }

    @Test func partOfANameFindsItsTimeZone() {
        let identifiers = TimeZoneSearch.places(matching: "pacific", locale: english).map(\.timeZoneIdentifier)
        #expect(identifiers.contains("America/Los_Angeles"))
    }

    @Test func foundTimeZonesHaveNoPlaceOnTheMap() {
        let places = TimeZoneSearch.places(matching: "utc", locale: english)
        #expect(!places.isEmpty)
        #expect(places.allSatisfy { $0.isTimeZone })
    }

    @Test func aTimeZoneWithTwoAbbreviationsAppearsOnce() {
        let identifiers = TimeZoneSearch.places(matching: "p", locale: english).map(\.timeZoneIdentifier)
        let pacificCount = identifiers.filter { $0 == "America/Los_Angeles" }.count
        #expect(pacificCount <= 1)
    }

    @Test func utcIsItsOwnZoneRatherThanGreenwichMeanTime() {
        let first = TimeZoneSearch.places(matching: "utc", locale: english).first
        #expect(first?.timeZoneIdentifier == "Etc/UTC")
        #expect(first?.name == "Coordinated Universal Time")
        #expect(first?.shortCode == "UTC")
    }

    @Test func aUTCOffsetFindsTheZonesAtThatOffset() {
        let identifiers = Set(TimeZoneSearch.places(matching: "UTC+2", locale: english, at: winter).map(\.timeZoneIdentifier))
        #expect(identifiers == ["Europe/Athens", "Africa/Harare"])
    }

    @Test func anOffsetIsFoundWithSpacesAndInLowerCase() {
        let spaced = TimeZoneSearch.places(matching: "utc + 2", locale: english, at: winter)
        #expect(spaced == TimeZoneSearch.places(matching: "UTC+2", locale: english, at: winter))
    }

    @Test func aGMTOffsetFindsTheSameZonesAsTheUTCOne() {
        let gmt = TimeZoneSearch.places(matching: "GMT+3", locale: english, at: winter)
        #expect(gmt == TimeZoneSearch.places(matching: "UTC+3", locale: english, at: winter))
        #expect(gmt.map(\.timeZoneIdentifier).contains("Europe/Moscow"))
    }

    @Test func aNegativeOffsetFindsZonesBehindUTC() {
        let identifiers = TimeZoneSearch.places(matching: "UTC-5", locale: english, at: winter).map(\.timeZoneIdentifier)
        #expect(identifiers.contains("America/New_York"))
        #expect(!identifiers.contains("America/Chicago"))
    }

    @Test func anOffsetWithMinutesFindsItsZone() {
        let identifiers = TimeZoneSearch.places(matching: "UTC+5:30", locale: english, at: winter).map(\.timeZoneIdentifier)
        #expect(identifiers == ["Asia/Kolkata"])
    }

    @Test func anOffsetSearchFollowsDaylightSaving() {
        let identifiers = TimeZoneSearch.places(matching: "UTC+3", locale: english, at: summer).map(\.timeZoneIdentifier)
        #expect(identifiers.contains("Europe/Athens"))
    }

    @Test func aLetterCodeWithAnOffsetFindsTheZonesThatFarFromIt() {
        let identifiers = TimeZoneSearch.places(matching: "EST + 2", locale: english, at: winter).map(\.timeZoneIdentifier)
        #expect(identifiers.contains("America/Argentina/Buenos_Aires"))
        #expect(TimeZoneSearch.places(matching: "EST + 2", locale: english, at: winter) == TimeZoneSearch.places(matching: "UTC-3", locale: english, at: winter))
    }

    @Test func aLetterCodeStartsFromItsZonesOffsetOnTheDay() {
        let summerSearch = TimeZoneSearch.places(matching: "EST+1", locale: english, at: summer)
        #expect(summerSearch == TimeZoneSearch.places(matching: "UTC-3", locale: english, at: summer))
    }

    @Test func aLetterCodeInLowerCaseCanGoBackwards() {
        let identifiers = TimeZoneSearch.places(matching: "pkt - 1", locale: english, at: winter).map(\.timeZoneIdentifier)
        #expect(identifiers == ["Asia/Dubai"])
    }

    @Test func anUnknownLetterCodeWithAnOffsetFindsNothing() {
        #expect(TimeZoneSearch.places(matching: "XYZ+2", locale: english, at: winter).isEmpty)
    }

    @Test func anOffsetFindsTheCitiesAtThatOffset() {
        let names = TimeZoneSearch.cities(matching: "UTC+2", at: winter).map(\.name)
        #expect(names.contains("Athens"))
        #expect(names.contains("Cairo"))
        #expect(!names.contains("Paris"))
    }

    @Test func citiesAreNamedWithoutTheirRegionOrUnderscores() {
        let names = TimeZoneSearch.cities(matching: "UTC-3", at: winter).map(\.name)
        #expect(names.contains("Buenos Aires"))
    }

    @Test func aCityWithARetiredNameAppearsOnce() {
        let identifiers = TimeZoneSearch.cities(matching: "UTC+2", at: winter).map(\.timeZoneIdentifier)
        #expect(identifiers.contains("Europe/Kyiv"))
        #expect(!identifiers.contains("Europe/Kiev"))
    }

    @Test func citiesComeInAlphabeticalOrder() {
        let names = TimeZoneSearch.cities(matching: "UTC+2", at: winter).map(\.name)
        #expect(names == names.sorted())
    }

    @Test func aLetterCodeWithAnOffsetFindsCitiesToo() {
        #expect(TimeZoneSearch.cities(matching: "EST + 7", at: winter) == TimeZoneSearch.cities(matching: "UTC+2", at: winter))
    }

    @Test func aQueryWithoutAnOffsetFindsNoCities() {
        #expect(TimeZoneSearch.cities(matching: "athens", at: winter).isEmpty)
    }

    @Test func anEmptyQueryFindsNothing() {
        #expect(TimeZoneSearch.places(matching: "  ", locale: english).isEmpty)
    }
}
