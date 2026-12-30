import AustrianLawLean.KAAZG.Ausnahmen
import AustrianLawLean.BaeckAG.Verwaltung

/-!
# Fragen zum Arbeitsrecht in Krankenanstalten und Bäckereien (Überstunden, Nacht, Ruhen, Urlaubstag, Strafen)

Keine Rechtsauskunft. Siehe README.

Die Fassungen sind die vom 29. Dezember 2026. Wo ein Gesetz schweigt, steht „Offen“, nie „Nein“. Die Lesarten
stehen im Kopf der jeweiligen Module.
-/

namespace AustrianLawLean.Fragen.ArbeitBesondereBerufeAusbau

open AustrianLawLean

/-- **Frage:** Sie arbeiten in Österreich in einem privaten Spital und haben an einem Tag achteinhalb Stunden gearbeitet, bei gewöhnlicher Verteilung der Woche. Sind die letzten 30 Minuten Überstunden?
    **Antwort:** Ja, wenn kein Kollektivvertrag etwas anderes regelt (oder eine Betriebsvereinbarung, wo kein Kollektivvertrag möglich ist): Überstunden beginnen über acht Stunden am Tag, bei anderer Verteilung der Woche über neun (§ 5 Abs 1 KA-AZG). -/
example : KAAZG.ueberstunde ⟨2026, 12, 29⟩ false false false 510 510 = some true := by decide

/-- **Frage:** Sie arbeiten in Österreich in einem Spital und stehen in einem Dienstverhältnis zum Land. Bekommen Sie für Überstunden den Zuschlag von 50 Prozent nach dem Krankenanstalten-Arbeitszeitgesetz?
    **Antwort:** Nein, diese Regeln gelten nicht für Bedienstete einer Gebietskörperschaft. Ob Sie einen Zuschlag bekommen, steht im Dienstrecht (§ 5 Abs 5 KA-AZG). -/
example : KAAZG.ueberstunde ⟨2026, 12, 29⟩ true false false 600 600 = none := by decide

/-- **Frage:** Sie arbeiten in Österreich regelmäßig oder in mindestens 30 Nächten im Jahr im Nachtdienst eines Krankenhauses und sind gerade 50 geworden. Haben Sie jetzt jedes Jahr Anspruch auf die Gesundheitsuntersuchung?
    **Antwort:** Ja, denn ab dem 50. Geburtstag oder nach zehn Jahren Nachtarbeit sind die Abstände ein Jahr statt zwei (§ 5b Abs 1 KA-AZG). -/
example : KAAZG.untersuchungsAbstandJahre ⟨1976, 12, 30⟩ ⟨2024, 3, 1⟩ ⟨2026, 12, 30⟩ = some 1 := by decide

/-- **Frage:** Sie arbeiten in einem österreichischen Spital und haben 2026 Ihr Einverständnis zu längeren Wochen gegeben. Sie widerrufen es am 3. Jänner 2027 schriftlich; der nächste Durchrechnungszeitraum beginnt am 1. März 2027. Gilt der Widerruf schon für diesen Zeitraum?
    **Antwort:** Ja, denn zwischen Widerruf und Beginn liegen mehr als acht Wochen (§ 11b Abs 1 KA-AZG). -/
example : KAAZG.widerrufWirksam true ⟨2027, 1, 3⟩ ⟨2027, 3, 1⟩ = .ja := by decide

/-- **Frage:** Ihr österreichisches Spital hat Überstunden über die Höchstgrenze im normalen Dienstplan eingeteilt. Ist das ein außergewöhnlicher Fall, in dem die Grenzen nicht gelten?
    **Antwort:** Nein. Überschreitungen, die aus der regulären Dienstplanung kommen, sind kein solcher Fall (§ 8 Abs 1 KA-AZG). -/
example : KAAZG.aussergewoehnlich true true true .ja .ja .nein = .nein := by decide

/-- **Frage:** Eine private Klinik in Österreich lässt Sie 2026 ohne Grund zu lange arbeiten. Kann der Dienstgeber dafür bestraft werden?
    **Antwort:** Ja, beim ersten Mal mit einer Geldstrafe von 218 bis 2 180 Euro, im Wiederholungsfall von 360 bis 3 600 Euro, wenn keine andere Vorschrift strenger straft (§ 12 Abs 1 KA-AZG). -/
example : KAAZG.strafeP12 ⟨2026, 12, 29⟩ .arbeitszeit false false false = .rahmen 218 2180 := by decide

/-- **Frage:** Sie arbeiten in einer österreichischen Bäckerei und haben eine Überstunde bei 15 Euro Stundenlohn. Genügen 7 Euro Zuschlag?
    **Antwort:** Nein, der Zuschlag muss mindestens 50 Prozent sein, also 7,50 Euro (§ 4 Abs 2 des Bäckereiarbeiter/innengesetzes). -/
example : BaeckAG.ueberstundenZuschlagGenuegt false 1500 60 700 = some false := by decide

/-- **Frage:** Sie sind 15 und Bäckerlehrling in Österreich. Darf Ihr Betrieb Sie regelmäßig um 5 Uhr beginnen lassen, ohne dass Sie vorher ärztlich untersucht wurden?
    **Antwort:** Nein. Regelmäßige Beschäftigung vor 6 Uhr verlangt eine Jugendlichenuntersuchung vor dem Beginn und dann jedes Jahr (§ 8 des Bäckereiarbeiter/innengesetzes). -/
example : BaeckAG.lehrlingFruehbeginn ⟨2011, 1, 1⟩ ⟨2026, 12, 29⟩ true true true false 300 = some .unzulaessig := by decide

/-- **Frage:** Sie arbeiten in einer österreichischen Bäckerei und wollen am 10. März 2027 Ihren selbst gewählten Urlaubstag nehmen. Genügt es, ihn am 10. Dezember 2026 schriftlich anzukündigen?
    **Antwort:** Ja, das ist genau drei Monate vorher und damit der letzte zulässige Tag. Einen Tag später ist es zu spät. Sagen Sie es also spätestens am 10. Dezember schriftlich (§ 14a Abs 1 des Bäckereiarbeiter/innengesetzes). -/
example : BaeckAG.urlaubstagAngekuendigt true ⟨2026, 12, 10⟩ ⟨2027, 3, 10⟩ = some .ja ∧
    BaeckAG.urlaubstagAngekuendigt true ⟨2026, 12, 11⟩ ⟨2027, 3, 10⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie arbeiten in einer österreichischen Bäckerei. Kann der Arbeitgeber bestraft werden, wenn er den Sonntagszuschlag nicht zahlt?
    **Antwort:** Das ist offen. Nach dem Bäckereiarbeiter/innengesetz nicht: Seine Strafbestimmung nennt den Zuschlag nicht (§ 20). Ob eine Strafe nach dem Lohn- und Sozialdumping-Bekämpfungsgesetz in Frage kommt, ist hier nicht geprüft. Fordern Sie den Zuschlag schriftlich nach. -/
example : BaeckAG.strafeP20 ⟨2026, 12, 29⟩ .p13 false false false = .nichtInP20 := by decide

/-- **Frage:** Sie arbeiten in einer österreichischen Bäckerei 20 Minuten lang am Stück Pause und später noch einmal 15 Minuten. Haben Sie damit Ihre gesetzliche Ruhepause bekommen?
    **Antwort:** Das ist offen. Verlangt ist eine Ruhepause von einer halben Stunde; ob zwei kürzere Teile genügen, sagt der Text nicht (§ 6 Abs 1 des Bäckereiarbeiter/innengesetzes). -/
example : BaeckAG.ruhepause [20, 15] = .offen := by decide

end AustrianLawLean.Fragen.ArbeitBesondereBerufeAusbau
