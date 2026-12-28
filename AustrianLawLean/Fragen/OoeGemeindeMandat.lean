import AustrianLawLean.OoeGO.Name
import AustrianLawLean.OoeGO.Gemeindegebiet
import AustrianLawLean.OoeGO.Mandat
import AustrianLawLean.OoeGO.Vorstandswahl

/-!
# Fragen: Gemeinde, Mandat und Gemeindevorstand in Oberösterreich

Beispielfragen an die Module zur Oö. Gemeindeordnung 1990. Die Antworten gelten im Modell, mit den dort genannten Lesarten und für
die verwendeten Stichtage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeGemeindeMandat

open AustrianLawLean.OoeGO
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie wollen in Oberösterreich das Gemeindewappen auf Ihre Vereinsfahne setzen und haben die Gemeinde am 4. Jänner
2027 darüber informiert. Dürfen Sie es schon am 1. Februar verwenden?
**Antwort:** Nein. Die vier Wochen, in denen der Gemeindevorstand untersagen kann, laufen noch (§ 4a Abs 2 Oö. GemO). Ab dem
2. Februar ist die Verwendung gestattet, wenn nichts untersagt wurde, und nur unter Wahrung des Ansehens der Gemeinde (§ 4a
Abs 1). -/
theorem frage_wappen :
    Name.wappen ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 1, 4⟩) none = some .fristLaeuft ∧
    Name.wappen ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ (some ⟨2027, 1, 4⟩) none = some .gestattet := by decide +kernel

/-- **Frage:** Der Gemeinderat einer oberösterreichischen Gemeinde mit 3.000 Einwohnern beschließt im Oktober 2026 mit 13 von 25
Stimmen den Antrag auf Erhebung zur Marktgemeinde. Kann die Landesregierung sie erheben?
**Antwort:** Nein. Seit dem 1. September 2026 braucht der Antrag zwei Drittel, bei 25 Anwesenden also 17 Stimmen (§ 3 Abs 3 Oö. GemO). -/
theorem frage_marktgemeinde :
    Name.erhebung ⟨2026, 10, 1⟩ .markt 3000 true true 13 25 = some .nein ∧
    Name.erhebung ⟨2026, 10, 1⟩ .markt 3000 true true 17 25 = some .ja := by decide +kernel

/-- **Frage:** Vor der Gemeinderatswahl 2027 weist die Statistik für Ihre oberösterreichische Gemeinde zum 31. Oktober 2025
2.400 Einwohnerinnen und Einwohner aus (§ 18 Abs 2). Hat der Gemeinderat 25
Mitglieder?
**Antwort:** Ja. Von 2.301 bis 5.000 sind es 25 (§ 18 Abs 1 Oö. GemO). -/
theorem frage_gemeinderatsgroesse : Mandat.gemeinderatGroesse 2027 2400 = some 25 := by decide

/-- **Frage:** Sie sind Gemeinderätin in Oberösterreich und haben am 4. Jänner 2027 Ihren unterschriebenen Verzicht im Gemeindeamt
abgegeben. Können Sie ihn am nächsten Tag zurückziehen?
**Antwort:** Nein. Nach dem Einlangen beim Gemeindeamt kann der Verzicht nicht widerrufen werden (§ 22 Oö. GemO). -/
theorem frage_verzicht_widerruf :
    Mandat.widerrufMoeglich ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ = some .nein ∧
    Mandat.verzichtWirksam ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true true none = some (some ⟨2027, 1, 4⟩) := by decide +kernel

/-- **Frage:** Ein Gemeinderat in Oberösterreich fehlt ohne Grund bei zwei Sitzungen hintereinander, obwohl der Bürgermeister ihn
aufgefordert hat. Verliert er deshalb sein Mandat wegen Weigerung?
**Antwort:** Nein. Die Weigerung wird erst bei drei Sitzungen hintereinander angenommen (§ 23 Abs 1 Z 6 Oö. GemO). -/
theorem frage_zwei_sitzungen :
    Mandat.weigerung ⟨2027, 1, 1⟩ true false false 2 = some .nein ∧
    Mandat.weigerung ⟨2027, 1, 1⟩ true false false 3 = some .ja := by decide +kernel

/-- **Frage:** Zwei oberösterreichische Gemeinden wollen sich zusammenschließen: In der einen stimmen 20 von 30 Anwesenden dafür,
in der anderen 12 von 19. Darf die Landesregierung die Vereinigung verordnen?
**Antwort:** Nein. Beide Gemeinderäte brauchen zwei Drittel; 12 von 19 sind zu wenig (§ 8 Abs 1 Oö. GemO). -/
theorem frage_vereinigung :
    Gemeindegebiet.weg ⟨2027, 1, 1⟩ .vereinigung false [(20, 30), (12, 19)] false = some .verordnungUnzulaessig := by
  decide +kernel

/-- **Frage:** Eine oberösterreichische Gemeinde soll in zwei Gemeinden getrennt werden. Kann die Trennung am 1. Mai 2027 in Kraft
treten?
**Antwort:** Nein. Eine Trennung kann nur mit dem Beginn eines Kalenderjahres in Kraft gesetzt werden (§ 12 Abs 1 Oö. GemO). -/
theorem frage_trennung_im_mai :
    Gemeindegebiet.inkrafttretenZulaessig ⟨2027, 1, 1⟩ .trennung ⟨2027, 5, 1⟩ = some false ∧
    Gemeindegebiet.inkrafttretenZulaessig ⟨2027, 1, 1⟩ .grenzaenderung ⟨2027, 5, 1⟩ = some true := by decide +kernel

/-- **Frage:** Im oberösterreichischen Gemeinderat haben die Listen 15, 9, 4 und 3 Mandate, und der Gemeindevorstand hat sieben
Mitglieder. Bekommt die kleinste Liste einen Sitz?
**Antwort:** Nein. Nach dem Höchstzahlverfahren (§ 26 Abs 2 Oö. GemO) entfallen 4, 2, 1 und 0 Sitze. -/
theorem frage_vorstandssitze :
    Vorstandswahl.vorstandsmandate ⟨2027, 1, 1⟩ [⟨15, 1⟩, ⟨9, 1⟩, ⟨4, 1⟩, ⟨3, 1⟩] 7 = some (some [4, 2, 1, 0]) := by
  decide +kernel

/-- **Frage:** Die zweitstärkste Fraktion in einem oberösterreichischen Gemeinderat mit 31 Mandaten hat 6 Sitze. Wählt bei zwei
Vizebürgermeistern diese Fraktion den zweiten?
**Antwort:** Ja, wenn diese Fraktion ein wählbares Mitglied im Gemeindevorstand hat; sonst wählt die stärkste (§ 27 Abs 5, im
Modell nicht gerechnet). 6 von 31 ist mindestens ein Sechstel; mit 5 Sitzen wählt ihn der ganze Gemeinderat (§ 27 Abs 3 Oö.
GemO). -/
theorem frage_zweiter_vizebuergermeister :
    Vorstandswahl.vizebuergermeister ⟨2027, 1, 1⟩ [⟨25, 900⟩, ⟨6, 500⟩] 31 2 = some (some ⟨[1, 1], 0⟩) ∧
    Vorstandswahl.vizebuergermeister ⟨2027, 1, 1⟩ [⟨26, 900⟩, ⟨5, 500⟩] 31 2 = some (some ⟨[1, 0], 1⟩) := by decide +kernel

/-- **Frage:** Eine Fraktion in Oberösterreich hat zehn Gemeinderäte, fünf unterschreiben den Wahlvorschlag für den
Gemeindevorstand. Ist er gültig?
**Antwort:** Nein. Es braucht mehr als die Hälfte, also sechs Unterschriften (§ 29 Abs 1 Oö. GemO). -/
theorem frage_wahlvorschlag :
    Vorstandswahl.vorschlagGueltig ⟨2027, 1, 1⟩ (List.replicate 5 1) 10 none = some .nein ∧
    Vorstandswahl.vorschlagGueltig ⟨2027, 1, 1⟩ (List.replicate 6 1) 10 none = some .ja := by decide +kernel

end AustrianLawLean.Fragen.OoeGemeindeMandat
