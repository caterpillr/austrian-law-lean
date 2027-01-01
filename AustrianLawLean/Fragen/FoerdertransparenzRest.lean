import AustrianLawLean.BgldFTG.Fristen
import AustrianLawLean.TirAFG.Fristen

/-!
# Fragen: Förderungen und ihre Transparenz in Burgenland und Tirol

Beispielfragen zum Burgenländischen Förderungstransparenzgesetz und zum Tiroler Arbeitnehmerförderungsgesetz. Die Antworten gelten für die
Fassung am 2. Januar 2027 und setzen die Annahmen der Module voraus (Zählweise in Tagen und Jahren, Verschiebung an freien Tagen offen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FoerdertransparenzRest

open AustrianLawLean
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Ende)

/-- **Frage:** Das Land Burgenland zahlt Ihnen am 2. März 2026 eine Förderung aus. Es ist keine Entschädigung, sie wird nicht aus einer Datenbank
    des Dachverbands abgerufen, und sie wird nicht schon anders an die Transparenzdatenbank gemeldet. Ist eine Mitteilung des Landes am
    17. März 2026 noch rechtzeitig?
    **Antwort:** Nein. Die Mitteilung ist spätestens innerhalb von 14 Tagen fällig, also bis 16. März 2026. Auch wenn die Meldung unzumutbar
    wäre, gilt diese Grenze (§ 10 Abs 1 Bgld FTG). -/
theorem frage_bgld_mitteilung_vierzehn_tage :
    BgldFTG.Fristen.mitteilungRechtzeitigBgld .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ .ja .nein .nein = some .nein ∧
    BgldFTG.Fristen.mitteilungRechtzeitigBgld .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .ja .nein .ja = some .ja ∧
    Foerdertransparenz.Fristen.mitteilungEnde ⟨2026, 3, 2⟩ = Ende.am (tagNr 2026 3 16) := by decide +kernel

/-- **Frage:** Eine Förderung des Landes Burgenland wurde am 1. Juni 2026 vollständig abgewickelt. Müssen die personenbezogenen Daten am
    4. Juni 2036 gelöscht sein?
    **Antwort:** Ja, wenn keine rechtliche Verpflichtung dagegensteht (§ 12 Abs 8 Bgld FTG). Am 3. Juni 2036 ist das noch offen: Der Jahrestag ist
    ein Sonntag, der Montag ist Pfingstmontag. -/
theorem frage_bgld_loeschung_zehn_jahre :
    BgldFTG.Fristen.loeschungNachAbwicklungBgld ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ .nein = .ja ∧
    BgldFTG.Fristen.loeschungNachAbwicklungBgld ⟨2026, 6, 1⟩ ⟨2036, 6, 3⟩ .nein = .offen := by decide +kernel

/-- **Frage:** Muss das Land Burgenland bis 1. März 2027 eine Vollständigkeitserklärung abgeben oder fehlende Leistungsangebote für 2026
    anführen?
    **Antwort:** Ja, bis 1. März 2027 (§ 9 Abs 3 Bgld FTG). Dieser Tag ist ein Montag. -/
theorem frage_bgld_vollstaendigkeit_2026 :
    BgldFTG.Fristen.vollstaendigkeitBgld 2026 = some (.ja, Ende.am (tagNr 2027 3 1)) := by decide +kernel

/-- **Frage:** Ist eine Förderung des Landes Burgenland, die ein vom Land verschiedener Rechtsträger unter Rechnungshof-Kontrolle auszahlt, am
    27. August 2026 schon zu melden?
    **Antwort:** Das ist offen. Für diese Stellen gilt der 28. August 2026 als spätester Beginn (§ 14 Abs 2 Bgld FTG); ob davor schon eine
    Pflicht besteht, sagt der Text nicht. Ab 28. August 2026 ist die Pflicht gegeben. -/
theorem frage_bgld_rechnungshof_rechtstraeger_beginn :
    BgldFTG.Fristen.zeitlichePflichtBgld .rechnungshofRechtstraeger ⟨2026, 8, 27⟩ .nein = .offen ∧
    BgldFTG.Fristen.zeitlichePflichtBgld .rechnungshofRechtstraeger ⟨2026, 8, 28⟩ .nein = .ja := by decide +kernel

/-- **Frage:** Das Förderverfahren des Landes Tirol, für das Sie Daten angegeben haben, endete am 1. Juni 2026. Müssen diese Daten am 2. Juni 2033
    gelöscht sein, wenn kein Verfahren mehr anhängig ist und keine längere Aufbewahrung vorgeschrieben ist?
    **Antwort:** Ja. Sieben Jahre nach dem Ende ist die Löschung fällig (§ 12 Abs 4 Tir AN-FöG). Am Jahrestag selbst, dem 1. Juni 2033, ist es offen. -/
theorem frage_tir_loeschung_sieben_jahre :
    TirAFG.Fristen.loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .nein = .ja ∧
    TirAFG.Fristen.loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 6, 1⟩ .nein = .offen ∧
    TirAFG.Fristen.loeschungFoerderverfahren ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .ja = .nein := by decide +kernel

/-- **Frage:** Das Förderverfahren des Landes Tirol, für das Sie Daten angegeben haben, endete im Jahr 2014. Gilt für diese Daten die Siebenjahresfrist?
    **Antwort:** Das ist offen. Die Fassung vor 2015 ist nicht geprüft; die Frist des § 12 Abs 4 Tir AN-FöG ist in der Fassung ab 2015 gelesen. -/
theorem frage_tir_loeschung_altfall :
    TirAFG.Fristen.loeschungFoerderverfahren ⟨2014, 6, 1⟩ ⟨2030, 1, 1⟩ .nein = .offen := by decide +kernel

end AustrianLawLean.Fragen.FoerdertransparenzRest
