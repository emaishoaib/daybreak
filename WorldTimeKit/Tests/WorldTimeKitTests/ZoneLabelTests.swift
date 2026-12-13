import Foundation
import Testing
import WorldTimeKit

struct ZoneLabelTests {
    let winter = Date(timeIntervalSince1970: 1_768_435_200)
    let summer = Date(timeIntervalSince1970: 1_784_073_600)

    private func label(_ identifier: String, at date: Date) -> String? {
        TimeZone(identifier: identifier)?.zoneLabel(at: date)
    }

    @Test func aZoneWithALetterCodeShowsBothTheCodeAndTheOffset() {
        #expect(label("America/New_York", at: winter) == "EST · UTC-5")
    }

    @Test func theOffsetFollowsDaylightSaving() {
        #expect(label("America/New_York", at: summer) == "EDT · UTC-4")
    }

    @Test func greenwichMeanTimeShowsAZeroOffset() {
        #expect(label("Europe/London", at: winter) == "GMT · UTC+0")
    }

    @Test func aZoneKnownOnlyByItsGMTOffsetShowsTheUTCOffsetAlone() {
        #expect(label("Asia/Karachi", at: winter) == "UTC+5")
    }

    @Test func utcItselfIsNotRepeated() {
        #expect(label("Etc/UTC", at: winter) == "UTC+0")
    }

    @Test func halfHourOffsetsShowTheMinutes() {
        #expect(label("Asia/Kolkata", at: winter) == "UTC+5:30")
    }

    @Test func quarterHourOffsetsShowTheMinutes() {
        #expect(label("Asia/Kathmandu", at: winter) == "UTC+5:45")
    }

    @Test func negativeOffsetsWithMinutesKeepTheirSign() {
        #expect(label("America/St_Johns", at: winter) == "UTC-3:30")
    }
}
