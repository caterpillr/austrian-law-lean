import AustrianLawLean.LFG.Registrierung
import AustrianLawLean.LFG.Luftverkehrsregeln
import AustrianLawLean.LFG.Versicherung
import AustrianLawLean.LFG.Strafen

/-!
# Fragen: Drohnen

Beispielfragen an die Module von AP 145 (Luftfahrtgesetz, Luftverkehrsregeln 2014; Betreiberalter, Kontrollzone, Haftungshöchstbetrag, Strafrahmen, Anzeigefrist). Die Antworten gelten im Modell (siehe Dateikopf der
Module); das unmittelbar anwendbare Unionsrecht über Drohnen ist nicht modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Drohnen

/-! ## Registrierung -/

open LFG.Registrierung in
/-- **Frage:** Mein Sohn ist 17 und hat sich eine Drohne gekauft. Kann er sich selbst als Betreiber registrieren lassen, auch wenn er die Nummer der Versicherungspolizze eingibt?
    **Antwort:** Nein, der Betreiber im Sinn der unionsrechtlichen Regelungen muss mindestens 18 Jahre alt sein (§ 24j Abs 6 LFG); die Polizzennummer allein genügt nicht (Abs 3), sie kommt zum Alter hinzu. Mit 18 und angegebener Polizzennummer
    sind die Voraussetzungen des LFG erfüllt; die Registrierung selbst regelt das Unionsrecht und ist hier nicht gerechnet. Ob er mit einer Drohne fliegen darf, die ein Erwachsener registriert hat, ist eine andere Frage
    (Fernpilot, Unionsrecht; nicht modelliert). -/
theorem frage_betreiber_17 :
    voraussetzung 17 true = .betreiberZuJung ∧ voraussetzung 18 true = .erfuellt := by
  decide

/-! ## Betrieb in der Nähe eines Flughafens -/

open LFG.Luftverkehrsregeln in
/-- **Frage:** Meine Drohne wiegt 249 Gramm und fliegt in 30 Metern Höhe innerhalb der Kontrollzone eines Flughafens. Braucht sie die Zustimmung der Flugverkehrskontrollstelle?
    **Antwort:** Nein, unbemannte Luftfahrzeuge mit einer höchstzulässigen Startmasse von weniger als 250 Gramm sind bis zu einer Flughöhe von 30 Metern über Grund von der Zustimmungspflicht ausgenommen (§ 18 Abs 6 Z 1 Luftverkehrsregeln 2014).
    Bei 250 Gramm oder bei 31 Metern Höhe braucht sie die Zustimmung. Andere Vorschriften (Unionsrecht, Flugbeschränkungsgebiete) bleiben, das Modell prüft nur diese Stelle. -/
theorem frage_kontrollzone_249_gramm :
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 30, startmasseG := 249, inKontrollzone := true } = [] ∧
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 30, startmasseG := 250, inKontrollzone := true } =
      [.zustimmungFlugverkehrskontrollstelle] ∧
    erfordernisse { gegenstand := .sonstigesUAS, hoeheM := 31, startmasseG := 249, inKontrollzone := true } =
      [.zustimmungFlugverkehrskontrollstelle] := by
  decide

/-! ## Haftung und Versicherung -/

/-- **Frage:** Meine Drohne wiegt drei Kilogramm. Ist meine Haftung für einen Unfall nach dem Luftfahrtgesetz mit 500 000 Sonderziehungsrechten (SZR) begrenzt, und muss meine Haftpflichtversicherung mindestens über diese Summe lauten, wenn ich die Drohne als
    Privatperson halte? **Antwort:** Ja, wenn die Drohne als „selbständig im Fluge verwendbares Luftfahrtgerät“ gilt (so rechnet das Modell): Ein solches Gerät unter 20 Kilogramm Gewicht haftet nach § 151 Abs 2 LFG je Unfall bis zu 500 000 SZR, und die Haftpflichtversicherung ist mindestens über die in § 151 vorgesehenen Beträge abzuschließen (§ 164 Abs 1 LFG); bei einer
    Drohne im Sinn des Unionsrechts gilt das über § 24j Abs 3 LFG, außer sie fliegt in der „offenen“ Kategorie und muss nicht registriert werden. Gilt die Drohne dagegen als Luftfahrzeug, greift die Staffel nach der höchstzulässigen Abflugmasse (§ 151 Abs 1): bei weniger als 500 Kilogramm 750 000 SZR; das Gesetz sagt nicht ausdrücklich, was für Drohnen gilt. Wie viel Euro ein SZR sind, sagt das Gesetz nicht (es kommt auf den Umrechnungszeitpunkt an); andere Anspruchsgrundlagen sind hier nicht gerechnet. -/
theorem frage_haftung_drei_kilo :
    LFG.Haftung.hoechstbetragSZR ⟨.luftfahrtgeraet, 3000, 3000⟩ = 500000 ∧
    LFG.Versicherung.mindestsumme .sonstiger ⟨.luftfahrtgeraet, 3000, 3000⟩ = .mindestens 500000 ∧
    LFG.Haftung.hoechstbetragSZR ⟨.luftfahrzeug, 3000, 3000⟩ = 750000 := by
  decide

/-! ## Strafe -/

open LFG.Strafen in
/-- **Frage:** Kann mich die Bezirksverwaltungsbehörde wegen eines Drohnenflugs, der gegen die Luftverkehrsregeln verstößt, mit 25 000 Euro Geldstrafe bestrafen? **Antwort:** Nein, die Geldstrafe beträgt höchstens 22 000 Euro (§ 169 Abs 1 LFG); nur bei erschwerenden Umständen kann daneben eine
    Freiheitsstrafe bis zu sechs Wochen verhängt werden, ohne erschwerende Umstände keine. Eine Mindeststrafe gibt es für diesen Fall nicht. Liegt ein gerichtlich strafbarer Tatbestand vor, gilt § 169 Abs 1 nicht; die Drohne kann für verfallen erklärt werden, wenn die Voraussetzungen des § 17 VStG vorliegen. -/
theorem frage_strafe_25000 :
    imRahmen (strafrahmen .allgemein false) 2500000 none = false ∧
    imRahmen (strafrahmen .allgemein false) 2200000 none = true ∧
    imRahmen (strafrahmen .allgemein false) 100000 (some 6) = false ∧
    imRahmen (strafrahmen .allgemein true) 100000 (some 6) = true := by
  decide

/-! ## Unfall: Anzeige beim Halter -/

open LFG.Haftung in
open AustrianLawLean.Grundlagen (Datum) in
/-- **Frage:** Eine fremde Drohne ist auf mein geparktes Auto gestürzt. Am Dienstag, 12. Jänner 2027, erfahre ich vom Schaden und davon, wem die Drohne gehört. Reicht es, wenn ich den Unfall dem Halter am Montag, 12. April 2027, anzeige? **Antwort:** Ja, der Geschädigte muss den Unfall
    innerhalb von drei Monaten ab Kenntnis von Schaden und Halter anzeigen (§ 155 LFG), und das Modell rechnet das Ende mit dem gleich bezifferten Tag, hier dem 12. April 2027 (§ 902 Abs 2 ABGB, Lesart). Am 13. April wäre die Anzeige zu spät und der Anspruch nach dem LFG verloren, es
    sei denn, die Anzeige unterblieb aus einem Grund, den ich nicht zu vertreten habe, oder der Halter hat innerhalb der Frist auf andere Weise vom Unfall erfahren. -/
theorem frage_anzeige_drei_monate :
    anzeigeFolge (⟨2027, 1, 12⟩ : Datum) (some ⟨2027, 4, 12⟩) false false = .bleibtBestehen ∧
    anzeigeFolge (⟨2027, 1, 12⟩ : Datum) (some ⟨2027, 4, 13⟩) false false = .verloren ∧
    anzeigeFolge (⟨2027, 1, 12⟩ : Datum) (some ⟨2027, 4, 13⟩) true false = .bleibtBestehen := by
  decide

end AustrianLawLean.Fragen.Drohnen
