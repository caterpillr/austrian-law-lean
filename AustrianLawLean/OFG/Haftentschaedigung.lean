import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Entschädigung für Haft und Freiheitsbeschränkung: §§ 13a, 13c, 14, 14a, 14b, 14c und 14d OFG 1947

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Opferfürsorgegesetz (OFG), BGBl. Nr. 183/1947, Gesetzesnummer 10008113:
§ 13a (`NOR40019744`, seit 1. 1. 2002), § 13c (`NOR40262466`, seit 6. 7. 2024), § 14 (`NOR40019745`), § 14a (`NOR40019746`),
§ 14b (`NOR40019747`), § 14c (`NOR40019748`, alle seit 1. 1. 2002), § 14d (`NOR40262467`, seit 6. 7. 2024). Quelle aller
Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 13a Abs 5 OFG:** „Als Entschädigung gebührt dem Opfer für jeden nachweislich in der Haft verbrachten Kalendermonat ein
  Betrag von 62,50 €. Mehrere Haftzeiten sind zusammenzuziehen, angefangene Monate gelten als volle Monate.“
* **§ 13a Abs 6 OFG** (Auszug): „Hinterbliebenen gebührt die Hälfte der im Abs. 5 vorgesehenen Entschädigung. Kindern (Abs. 2
  lit. b), deren beide Elternteile in Haft waren, gebührt für zeitlich zusammenfallende Haftmonate der Eltern eine
  Entschädigung in der Höhe von je 93,75 €.“ und „Ist das Opfer in der Haft gestorben, gebührt der Witwe oder
  Lebensgefährtin, sofern sie bis zum 9. Mai 1945 nach dem Opfer keine Versorgungsleistungen aus öffentlichen Mitteln
  erhalten hat, eine Entschädigung von mindestens 726,73 €.“
* **§ 13a Abs 7 OFG:** „Beim Zusammentreffen von Ansprüchen nach Abs. 1 und 2 gebührt eine Entschädigung von 93,75 € für
  jeden Monat einer zeitlich zusammenfallenden Haft.“
* **§ 13a Abs 8 OFG:** „Hinterbliebene haben keinen Anspruch auf Entschädigung, wenn das Opfer oder ein anderer
  Hinterbliebener die Entschädigung erhalten hat.“
* **§ 13a Abs 4 OFG:** „Eine Mitschuld an der Haft des Opfers schließt eine Anspruchsberechtigung aus.“
* **§ 14 Abs 4 OFG:** „Als Entschädigung gebührt den Anspruchsberechtigten gemäß Abs. 2 für jeden nachgewiesenen
  Kalendermonat der Freiheitsbeschränkung ein Betrag von 25,44 €.“
* **§ 14 Abs 6 OFG:** „Ist für eine der in Abs. 2 angeführten Freiheitsbeschränkungen bereits eine Leistung gemäß § 13a oder
  § 13c gewährt worden, wird diese Leistung auf die gemäß Abs. 4 zustehende Entschädigung angerechnet.“
* **§ 14a Abs 1 OFG** (Auszug): „den Judenstern durch mindestens sechs Monate getragen haben, ist eine einmalige Entschädigung
  von 436,04 € zu gewähren.“
* **§ 14a Abs 2 OFG:** „Auf diese Entschädigung sind Leistungen nach §§ 13a, 13c oder 14 anzurechnen, es sei denn, daß der
  Zeitraum nach Abs. 1 nicht mit dem Zeitraum einer anderen Freiheitsbeschränkung zusammenfällt.“
* **§ 14b Abs 1 OFG** (Auszug): „eine einmalige Entschädigung in der Höhe von 726,73 €.“
* **§ 14b Abs 3 OFG:** „Auf die Entschädigung gemäß Abs. 1 sind Entschädigungen, die für den Einkommensschaden auf Grund
  anderer gesetzlicher Bestimmungen empfangen wurden, anzurechnen.“
* **§ 14c OFG** (Auszug): „durch mindestens dreieinhalb Jahre unterbrechen mußten, eine einmalige Entschädigung in der Höhe
  von 436,04 €.“
* **§ 14d Abs 1 OFG:** „Von den Entschädigungen gemäß §§ 14a bis c sind Personen ausgeschlossen, die auf Grund vorangeführter
  Tatbestände Anspruch auf Entschädigung gegenüber einem anderen Staat haben.“

## Geltungsbeginn

§ 19 Abs 8 Z 2 OFG setzt die Eurobeträge der §§ 13a Abs 5 bis 7, 14 Abs 4, 14a Abs 1, 14b Abs 1 und 2 und 14c mit
1. Jänner 2002 in Kraft; davor galten Schillingbeträge. § 13c und § 14d gelten in der modellierten Fassung seit 6. Juli 2024:
Die frühere Fassung (`NOR12092784`, § 14d `NOR12092791`) wandte § 15 Abs 2 (Ausschluss nach gerichtlicher Verurteilung)
sinngemäß an, § 14d auch auf Ansprüche nach § 14. Jede Funktion, die einen Betrag nennt, nimmt den Tag der Antragstellung (`stichtag`) und gibt vor dem
jeweiligen Tag `none`. **Lesart:** Maßgeblich ist der Tag der Antragstellung; das Gesetz sagt nicht, welcher Tag über die
Fassung entscheidet.

## Rechtsprechung

Abfragen vom 25. Dezember 2026, Rechtssätze: VwGH `OFG §13a` 48 Treffer, `OFG §14` 84 Treffer, `OFG §14a` ein Treffer; VfGH
`OFG §13a` drei Treffer, `OFG §14` und `§14a` keiner; OGH `OFG §13a` zwei Treffer (RS0000498, RS0071015: Pfändbarkeit und
Todeserklärung, keine Regel dieses Moduls), `§14` und `§14a` keiner; BVwG keiner.
Die VfGH-Rechtssätze ergingen zur alten Fassung (12. Novelle BGBl. Nr. 101/1961) und widersprechen dem Modell nicht:
* **B 209/63** (12. 3. 1964, ECLI:AT:VFGH:1964:B209.1964): beim Zusammentreffen eigener und abgeleiteter Haftzeiten gibt es nur
  die Höhe für eigene Haft; § 13a Abs 7 ist verfassungsrechtlich unbedenklich. (Alte Fassung: der geltende Abs 7 gibt 93,75 €.)
* **B 214/63** (9. 3. 1964, ECLI:AT:VFGH:1964:B214.1964): § 13a Abs 9 (wirtschaftliche Lage) ist unbedenklich.
* **B 92/64** (15. 12. 1964, ECLI:AT:VFGH:1964:B92.1964): § 15 Abs 2 und § 13a sind unbedenklich.
* **VwGH 1369/67** (ECLI:AT:VWGH:1967:1967001369.X01, 8. 11. 1967), Stammrechtssatz wie 0057/63, zu § 13a Abs 6 idF 77/1957:
  »Für zeitlich nicht zusammenfallende Haftmonate kann ein Kind eine Entschädigung nur entweder für die vom Vater oder für
  die von der Mutter verbüßte Haft erhalten.« (`kindBeiderEltern`; zur früheren Fassung ergangen, der Satz über die
  zusammenfallenden Monate steht gleichlautend im geltenden Text.)
* **VwGH 0747/71** (ECLI:AT:VWGH:1971:1971000747.X01, 15. 12. 1971): »Die Ausschlussbestimmung des § 13c Abs 4 bezieht sich
  nicht auch auf die in § 13a Abs 1 des Opferfürsorgegesetzes genannten Personen.« Deshalb hat `anspruch13a` keine Eingabe zu
  Ansprüchen gegen andere Staaten.
* **VwGH 1708/65** (ECLI:AT:VWGH:1966:1965001708.X01, 30. 3. 1966): keine Entschädigung nach § 14a Abs 1 für nach dem
  13. März 1928 geborene Personen, die nie österreichische Staatsbürger waren (`judenstern`, Eingabe `berechtigt`).
* **VwGH 0745/64** (ECLI:AT:VWGH:1965:1964000745.X01, 17. 3. 1965): Der Hinterbliebene hat keinen Anspruch, wenn die Entschädigung bereits das Opfer oder ein
  anderer Hinterbliebener erhalten hat, »gleichgültig, ob zu Recht oder zu Unrecht« (`andererErhalten`).

## Befunde

* **Gemeinsame Haft der Eltern (`kinder_beide_eltern`):** Ein Kind erhält für gemeinsame Haftmonate beider Eltern je 93,75 €;
  das sind 150 vom Hundert des vollen Satzes von 62,50 € (zwei halbe Sätze wären zusammen nur 62,50 €). **Lesart:** „je“ bezieht sich auf den
  Haftmonat, nicht auf den Elternteil.
* **§ 14a rechnet Anrechnung nur bei Überschneidung (`judenstern_ohne_ueberschneidung`):** Fällt das Tragen des Sterns nicht
  mit einer anderen Freiheitsbeschränkung zusammen, wird nichts angerechnet; bei teilweiser Überschneidung sagt der Text
  nicht, in welcher Höhe (`judenstern_teilweise_offen`).

**Annahmen:** (1) Die Haftmonate (`Monate`) sind nach § 13a Abs 5 bereits zusammengezogen: volle Monate und ein Rest von
Tagen. (2) Der Anspruch setzt die Amtsbescheinigung oder den Opferausweis voraus (Abs 1); das ist eine Eingabe.
(3) Die Anrechnung eines fremden Anspruchs (§ 13c Abs 4, § 14 Abs 5, § 14d Abs 1) ist ein Ausschluss, keine Kürzung.

## Nicht modelliert

* § 13c Abs 3 (Hinterbliebene nach den Opfern des Abs 1).
* Die Rangfolge und die Voraussetzungen der Hinterbliebenen nach § 13a Abs 2 und 3 (Haushalt, Unterhalt, soziale
  Bedürftigkeit) und die Berechtigung zur ungeteilten Hand mehrerer Hinterbliebener (Abs 6 Satz 3).
* Die Vermutung der Haft bis 9. Mai 1945 (§ 13a Abs 9) und der Ersatz von Haft- und Gerichtskosten (§ 13b).
* § 14 Abs 2 lit a bis d im Einzelnen und § 14 Abs 3 und 7; die Tatbestände sind eine Wertung.
* § 14b Abs 2 (Witwen und Lebensgefährtinnen): Die drei mit „oder“ verbundenen Fälle lassen mehrere Lesarten zu.
* Die Anrechnung einer der Witwe schon als Hinterbliebene geleisteten Haftentschädigung (Art. II BGBl. Nr. 323/1963).
* Die Geltendmachung und das Verfahren (§ 13d).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13a, 13c, 14, 14a bis 14d OFG | `haft_opfer_14_monate`, `kinder_beide_eltern`, `judenstern_ohne_ueberschneidung`

namespace AustrianLawLean.OFG.Haftentschaedigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 19 Abs 8 Z 2 OFG: Die Eurobeträge gelten ab 1. Jänner 2002. -/
def euroAb : Datum := ⟨2002, 1, 1⟩

/-- Tag des Inkrafttretens der geltenden Fassungen der §§ 13c und 14d: 6. Juli 2024. -/
def neuAb : Datum := ⟨2024, 7, 6⟩

/-- Zusammengezogene Haft- oder Beschränkungszeit: volle Kalendermonate und übrige Tage. -/
structure Monate where
  volle : Nat
  restTage : Nat

/-- § 13a Abs 5 Satz 2 und § 14 Abs 4 Satz 2 OFG: angefangene Monate gelten als volle Monate. -/
def Monate.angefangene (m : Monate) : Nat := m.volle + (if 0 < m.restTage then 1 else 0)

/-- § 13a Abs 5 Satz 1 OFG: Satz je Haftmonat für das Opfer, in Cent. -/
def satzOpferCent : Nat := 6250
/-- § 13a Abs 6 Satz 1 OFG: die Hälfte für Hinterbliebene. -/
def satzHinterbliebeneCent : Nat := satzOpferCent / 2
/-- § 13a Abs 6 Satz 2 und Abs 7 OFG: Satz je Monat zusammenfallender Haft. -/
def satzZusammenCent : Nat := 9375
/-- § 13a Abs 6 OFG: Mindestbetrag für die Witwe oder Lebensgefährtin bei Tod in der Haft und den gleichgestellten Fällen. -/
def mindestWitweCent : Nat := 72673

/-- Voraussetzungen nach § 13a Abs 1, 4 und 8 OFG. -/
structure Haftfall where
  /-- Antragstag. -/
  stichtag : Datum
  /-- § 13a Abs 1: Inhaber einer Amtsbescheinigung oder eines Opferausweises; bei Hinterbliebenen nach Abs 2 das Opfer
  (oder der Anspruch des Opfers darauf). -/
  ausweis : Bool
  /-- § 13a Abs 1: Haft zwischen 6. März 1933 und 9. Mai 1945 aus politischen Gründen oder aus Gründen der Abstammung,
  Religion oder Nationalität. -/
  haftAusGruenden : Wertung
  /-- § 13a Abs 4: Mitschuld an der Haft des Opfers. -/
  mitschuld : Wertung
  /-- Zusammengezogene Haftzeit des Opfers. -/
  haft : Monate

/-- § 13a Abs 1 und 4 OFG: Anspruch dem Grunde nach. Feststehende Mängel entscheiden vor offenen Wertungen. -/
def anspruch13a (f : Haftfall) : Wertung :=
  if !f.ausweis then .nein
  else match f.mitschuld, f.haftAusGruenden with
    | .ja, _ => .nein
    | _, .nein => .nein
    | .nein, .ja => .ja
    | _, _ => .offen

/-- § 13a Abs 5 OFG: Entschädigung des Opfers in Cent. `none` vor dem 1. Jänner 2002 und wenn der Anspruch nicht
feststeht. -/
def entschaedigungOpfer (f : Haftfall) : Option Nat :=
  if Datum.lt f.stichtag euroAb then none
  else match anspruch13a f with
    | .ja => some (f.haft.angefangene * satzOpferCent)
    | .nein => some 0
    | .offen => none

/-- § 13a Abs 6 Satz 4 und 5 OFG: Todesumstände, die den Mindestbetrag auslösen. -/
inductive Todesumstand where
  /-- Kein Fall des Mindestbetrags. -/
  | sonst
  /-- In der Haft gestorben. -/
  | inHaft
  /-- Beim Fluchtversuch vor der Verhaftung getötet, Selbstmord wegen unmittelbar drohender Verhaftung oder als Opfer des
  Kampfes nach § 1 Abs 1 gefallen: eine Haft ist nicht nötig. -/
  | ohneHaft
  deriving DecidableEq, Repr

/-- § 13a Abs 6 und 8 OFG: Entschädigung der Hinterbliebenen nach einem Opfer. `witwe`: die Berechtigte ist Witwe oder
Lebensgefährtin, erfüllt Abs 2 lit a und hat bis 9. Mai 1945 keine Versorgungsleistung nach dem Opfer erhalten.
Abs 8: `andererErhalten` (das Opfer oder ein anderer Hinterbliebener hat die Entschädigung erhalten) schließt aus.
`witweSelbstErhalten`: Der Witwe wurde sie als Hinterbliebene schon geleistet. In einem Fall des Mindestbetrags ist dann
`none`: Art. II BGBl. Nr. 323/1963 rechnet das Geleistete auf eine Entschädigung nach Art. I Z 12 an (nicht gelesen), eine
Nachzahlung ist also nicht ausgeschlossen. Bei den Fällen ohne Haft gebührt der Mindestbetrag, auch wenn keine Haftmonate zu
entschädigen sind (**Lesart:** die Mitschuld nach Abs 4 betrifft nur die Haft); liegt die Hälfte nicht darüber, ist der Betrag
auch bei offenem Haftanspruch bestimmt. `f.ausweis` gilt für das Opfer (Abs 2). -/
def entschaedigungHinterbliebene (f : Haftfall) (tod : Todesumstand) (witwe andererErhalten witweSelbstErhalten : Bool) :
    Option Nat :=
  if Datum.lt f.stichtag euroAb then none
  else if !f.ausweis then some 0
  else if andererErhalten then some 0
  else if witweSelbstErhalten then (if witwe && tod != .sonst then none else some 0)
  else
    let halb : Option Nat := match anspruch13a f with
      | .ja => some (f.haft.angefangene * satzHinterbliebeneCent)
      | .nein => some 0
      | .offen => none
    if witwe then
      match tod with
      | .sonst => halb
      | .inHaft => if anspruch13a f = .nein then some 0 else halb.map (max · mindestWitweCent)
      | .ohneHaft =>
        if f.haft.angefangene * satzHinterbliebeneCent ≤ mindestWitweCent then some mindestWitweCent
        else halb.map (max · mindestWitweCent)
    else halb

/-- § 13a Abs 6 Satz 2 und Abs 7 OFG: Entschädigung für die zeitlich zusammenfallenden Haftmonate (beide Eltern des Kindes,
oder eigene und abgeleitete Haft). -/
def zusammenfallendCent (stichtag : Datum) (m : Monate) : Option Nat :=
  if Datum.lt stichtag euroAb then none else some (m.angefangene * satzZusammenCent)

/-- § 13a Abs 6 Satz 1 und 2 OFG mit VwGH 1369/67: Ein Kind, dessen beide Elternteile in Haft waren, erhält für die
zusammenfallenden Monate je 93,75 € und für nicht zusammenfallende Monate die Hälfte des Satzes nur nach einem Elternteil,
hier nach dem mit den meisten (**Anwendung:** welcher Elternteil zu wählen ist, sagt der Rechtssatz nicht; § 13a Abs 6 Satz 3
spricht nur ein Opfer zu). Reine Rechengröße: Ob der Anspruch besteht (§ 13a Abs 1, 2, 4 und 8, Vorrang der Witwe) und
wie mehrere Kinder teilen (Abs 6 Satz 3), prüft sie nicht. `vater` und `mutter` sind die angefangenen Haftmonate, `gemeinsam` die zusammenfallenden. -/
def kindBeiderEltern (stichtag : Datum) (vater mutter gemeinsam : Nat) : Option Nat :=
  if Datum.lt stichtag euroAb then none
  else if vater < gemeinsam ∨ mutter < gemeinsam then none
  else some (gemeinsam * satzZusammenCent + max (vater - gemeinsam) (mutter - gemeinsam) * satzHinterbliebeneCent)

/-- § 13c Abs 1 und 4 OFG: Personen ohne österreichische Staatsbürgerschaft mit Bundesbürgerschaft am 13. März 1938 oder
mehr als zehn Jahren Wohnsitz davor (`bindung`), Opferkreis (`opfer`), kein Anspruch gegen einen anderen Staat. Wer die
österreichische Staatsbürgerschaft besitzt (`staatsbuerger`), fällt nicht unter Abs 1 (sondern unmittelbar unter § 13a). Vor dem
6. Juli 2024 `none` (die frühere Fassung band § 15 Abs 2 ein). `kindNach1928` ist der Fall des Abs 2 (nach dem 13. März 1928
geboren, 1938 nicht Bundesbürger, Eltern erfüllen Abs 1): Er verlangt weder eigene Bindung noch das Fehlen der
Staatsbürgerschaft. `ja` öffnet nur den Weg zu den §§ 13a und 13b; Haft und Mitschuld prüft `anspruch13a`. -/
def leistung13c (stichtag : Datum) (kindNach1928 staatsbuerger : Bool) (bindung opfer : Wertung)
    (anspruchAndererStaat : Bool) : Option Wertung :=
  if Datum.lt stichtag neuAb then none
  else if anspruchAndererStaat then some .nein
  else if kindNach1928 then some opfer
  else if staatsbuerger then some .nein
  else some (Wertung.und bindung opfer)

/-- § 14 Abs 4 und 5 OFG: Entschädigung für Freiheitsbeschränkungen nach § 14 Abs 2, mit Anrechnung nach Abs 6 einer
bereits gewährten Leistung nach § 13a oder § 13c. `bereits13` ist nach § 14 Abs 6 nur eine Leistung „für eine der in Abs. 2
angeführten Freiheitsbeschränkungen“. `berechtigt` ist die Wertung zu § 14 Abs 1 bis 3. Vor dem 6. Juli 2024
`none`, weil § 14d Abs 2 damals § 15 Abs 2 (Ausschluss nach Verurteilung) auch hier sinngemäß anwandte. -/
def entschaedigung14 (stichtag : Datum) (berechtigt : Wertung) (anspruchAndererStaat : Bool) (m : Monate)
    (bereits13 : Nat) : Option Nat :=
  if Datum.lt stichtag neuAb then none
  else if anspruchAndererStaat then some 0
  else match berechtigt with
    | .ja => some (m.angefangene * 2544 - bereits13)
    | .nein => some 0
    | .offen => none

/-- Überschneidung des Judenstern-Zeitraums mit anderen Freiheitsbeschränkungen nach § 14a Abs 2 OFG. -/
inductive Ueberschneidung where
  | keine
  | ganz
  | teilweise
  deriving DecidableEq, Repr

/-- § 14a Abs 1 und 2 und § 14d Abs 1 OFG: Entschädigung für das Tragen des Judensterns. `monate` sind volle Monate des
Tragens, `berechtigt` der Personenkreis des Abs 1 (österreichische Staatsbürger oder am 13. März 1938 Bundesbürger oder
mehr als zehn Jahre Wohnsitz davor) und die Anordnung (VwGH 1708/65: keine Analogie zu § 13c Abs 2 und § 14 Abs 3 für
Personen, die nie österreichische Staatsbürger waren und nach dem 13. März 1928 geboren wurden), `andereLeistungen` die Leistungen nach §§ 13a, 13c oder 14 in Cent. Vor dem 6. Juli 2024 `none`, weil § 14d damals
§ 15 Abs 2 einband; bei teilweiser Überschneidung `none`, wenn angerechnet werden könnte. -/
def judenstern (stichtag : Datum) (berechtigt : Wertung) (monate : Nat) (anspruchAndererStaat : Bool)
    (u : Ueberschneidung) (andereLeistungen : Nat) : Option Nat :=
  if Datum.lt stichtag neuAb then none
  else if decide (monate < 6) || anspruchAndererStaat then some 0
  else match berechtigt with
    | .nein => some 0
    | .offen => none
    | .ja => match u with
      | .keine => some 43604
      | .ganz => some (43604 - andereLeistungen)
      | .teilweise => if andereLeistungen = 0 then some 43604 else none

/-- § 14b Abs 1 und 3 und § 14d Abs 1 OFG: Entschädigung für den Einkommensschaden. `schaden` ist die Minderung nach
§ 1 Abs 2 lit d, `ausweis` die Amtsbescheinigung oder der Opferausweis. -/
def einkommensschaden (stichtag : Datum) (ausweis : Bool) (schaden : Wertung) (anspruchAndererStaat : Bool)
    (andereEntschaedigung : Nat) : Option Nat :=
  if Datum.lt stichtag neuAb then none
  else if !ausweis || anspruchAndererStaat then some 0
  else match schaden with
    | .ja => some (72673 - andereEntschaedigung)
    | .nein => some 0
    | .offen => none

/-- § 14c und § 14d Abs 1 OFG: Entschädigung für abgebrochene oder unterbrochene Ausbildung. Ein Abbruch genügt immer
(auch die nicht aufgenommene Ausbildung), eine Unterbrechung ab dreieinhalb Jahren (42 Monaten). `verfolgung`: Abbruch oder
Unterbrechung geschah durch Verfolgungsmaßnahmen gegen die Person selbst oder ihre Eltern. -/
def ausbildung (stichtag : Datum) (ausweis : Bool) (verfolgung : Wertung) (abbruch : Bool) (unterbrechungMonate : Nat)
    (anspruchAndererStaat : Bool) : Option Nat :=
  if Datum.lt stichtag neuAb then none
  else if !ausweis || anspruchAndererStaat then some 0
  else if !(abbruch || decide (42 ≤ unterbrechungMonate)) then some 0
  else match verfolgung with
    | .ja => some 43604
    | .nein => some 0
    | .offen => none

/-! ## Beispiele, Grenzen und Sätze -/

/-- Ein Haftfall am 1. März 2026 mit 13 Monaten und 5 Tagen Haft. -/
def beispielHaft : Haftfall :=
  { stichtag := ⟨2026, 3, 1⟩, ausweis := true, haftAusGruenden := .ja, mitschuld := .nein, haft := ⟨13, 5⟩ }

/-- Angefangene Monate zählen voll: 13 Monate und 5 Tage sind 14 Monate, 875,00 €. -/
theorem haft_opfer_14_monate :
    beispielHaft.haft.angefangene = 14 ∧ entschaedigungOpfer beispielHaft = some 87500 := by decide

/-- Grenze: 13 Monate ohne Resttage sind 13 Monate, ein Tag Rest macht 14. -/
theorem monate_grenze : (Monate.mk 13 0).angefangene = 13 ∧ (Monate.mk 13 1).angefangene = 14 := by decide

/-- Hinterbliebene erhalten die Hälfte; bei Tod in der Haft erhält die Witwe mindestens 726,73 €. -/
theorem hinterbliebene_halb_und_mindest :
    entschaedigungHinterbliebene beispielHaft .sonst true false false = some 43750 ∧
    entschaedigungHinterbliebene beispielHaft .inHaft true false false = some 72673 ∧
    entschaedigungHinterbliebene beispielHaft .inHaft false false false = some 43750 ∧
    entschaedigungHinterbliebene beispielHaft .sonst true false true = some 0 ∧
    entschaedigungHinterbliebene beispielHaft .inHaft true true false = some 0 ∧
    entschaedigungHinterbliebene beispielHaft .inHaft true false true = none := by decide

/-- § 13a Abs 6 letzter Satz: Ohne jede Haft (Tod beim Fluchtversuch) gebührt der Witwe der Mindestbetrag, anderen nichts. -/
theorem mindest_ohne_haft :
    entschaedigungHinterbliebene { beispielHaft with haftAusGruenden := .nein, haft := ⟨0, 0⟩ } .ohneHaft true false false =
      some 72673 ∧
    entschaedigungHinterbliebene { beispielHaft with haftAusGruenden := .nein, haft := ⟨0, 0⟩ } .ohneHaft false false false =
      some 0 ∧
    entschaedigungHinterbliebene { beispielHaft with ausweis := false } .ohneHaft true false false = some 0 := by decide

/-- Der Mindestbetrag greift nur, solange die Hälfte darunter liegt: ab 24 Monaten ist die Hälfte höher. -/
theorem mindest_bis_23_monate :
    entschaedigungHinterbliebene { beispielHaft with haft := ⟨23, 0⟩ } .inHaft true false false = some 72673 ∧
    entschaedigungHinterbliebene { beispielHaft with haft := ⟨24, 0⟩ } .inHaft true false false = some 75000 := by decide

/-- § 13a Abs 6: Beim Tod ohne nötige Haft ist der Betrag bis 23 Monate auch bei offenem Haftanspruch der Mindestbetrag,
darüber nicht mehr. -/
theorem mindest_ohne_haft_offen :
    entschaedigungHinterbliebene { beispielHaft with mitschuld := .offen, haft := ⟨23, 0⟩ } .ohneHaft true false false =
      some 72673 ∧
    entschaedigungHinterbliebene { beispielHaft with mitschuld := .offen, haft := ⟨24, 0⟩ } .ohneHaft true false false =
      none := by decide

/-- § 13a Abs 1: Ohne Ausweis, mit Mitschuld oder ohne Gründe gibt es nichts, auch wenn anderes offen ist. -/
theorem maengel_vor_offen :
    anspruch13a { beispielHaft with ausweis := false, mitschuld := .offen } = .nein ∧
    anspruch13a { beispielHaft with mitschuld := .ja, haftAusGruenden := .offen } = .nein ∧
    anspruch13a { beispielHaft with haftAusGruenden := .nein, mitschuld := .offen } = .nein ∧
    anspruch13a { beispielHaft with mitschuld := .offen } = .offen := by decide

/-- Vor dem 1. Jänner 2002 nennt das Modell keinen Betrag. -/
theorem vor_euro_nichts :
    entschaedigungOpfer { beispielHaft with stichtag := ⟨2001, 12, 31⟩ } = none ∧
    entschaedigungOpfer { beispielHaft with stichtag := ⟨2002, 1, 1⟩ } = some 87500 := by decide

/-- § 13a Abs 6 Satz 2: je gemeinsamen Haftmonat der Eltern 93,75 €. -/
theorem kinder_beide_eltern :
    zusammenfallendCent ⟨2026, 3, 1⟩ ⟨10, 0⟩ = some 93750 ∧ satzZusammenCent = satzOpferCent + satzHinterbliebeneCent := by
  decide

/-- Vater 12, Mutter 8 Monate, davon 6 gemeinsam: 6 · 93,75 € und 6 · 31,25 € (nur nach dem Vater). Mehr gemeinsame als
eigene Monate sind eine unmögliche Eingabe. -/
theorem kind_nur_ein_elternteil :
    kindBeiderEltern ⟨2026, 3, 1⟩ 12 8 6 = some 75000 ∧ kindBeiderEltern ⟨2026, 3, 1⟩ 8 12 6 = some 75000 ∧
    kindBeiderEltern ⟨2026, 3, 1⟩ 5 12 6 = none ∧ kindBeiderEltern ⟨2001, 12, 31⟩ 12 8 6 = none := by decide

/-- § 14 Abs 4 und 6: Zehn angefangene Monate sind 254,40 €; eine höhere Leistung nach § 13a lässt nichts übrig. -/
theorem freiheitsbeschraenkung_anrechnung :
    entschaedigung14 ⟨2026, 3, 1⟩ .ja false ⟨9, 1⟩ 0 = some 25440 ∧
    entschaedigung14 ⟨2026, 3, 1⟩ .ja false ⟨9, 1⟩ 10000 = some 15440 ∧
    entschaedigung14 ⟨2026, 3, 1⟩ .ja false ⟨9, 1⟩ 87500 = some 0 ∧
    entschaedigung14 ⟨2026, 3, 1⟩ .ja true ⟨9, 1⟩ 0 = some 0 ∧
    entschaedigung14 ⟨2026, 3, 1⟩ .offen false ⟨9, 1⟩ 0 = none := by decide

/-- § 14a: Ohne Überschneidung wird nichts angerechnet, bei voller Überschneidung alles. -/
theorem judenstern_ohne_ueberschneidung :
    judenstern ⟨2026, 3, 1⟩ .ja 6 false .keine 20000 = some 43604 ∧
    judenstern ⟨2026, 3, 1⟩ .ja 6 false .ganz 20000 = some 23604 ∧
    judenstern ⟨2026, 3, 1⟩ .ja 5 false .keine 0 = some 0 ∧
    judenstern ⟨2026, 3, 1⟩ .ja 6 true .keine 0 = some 0 ∧ judenstern ⟨2026, 3, 1⟩ .nein 6 false .keine 0 = some 0 ∧
    judenstern ⟨2026, 3, 1⟩ .offen 6 false .keine 0 = none := by decide

/-- § 14a Abs 2: Bei teilweiser Überschneidung mit einer anderen Leistung sagt der Text keinen Betrag. -/
theorem judenstern_teilweise_offen :
    judenstern ⟨2026, 3, 1⟩ .ja 7 false .teilweise 20000 = none ∧
    judenstern ⟨2026, 3, 1⟩ .ja 7 false .teilweise 0 = some 43604 ∧
    judenstern ⟨2024, 7, 5⟩ .ja 7 false .keine 0 = none ∧ judenstern ⟨2024, 7, 6⟩ .ja 7 false .keine 0 = some 43604 := by decide

/-- §§ 14b und 14c: Beträge, Anrechnung und die Schwelle von 42 Monaten. -/
theorem einkommen_und_ausbildung :
    einkommensschaden ⟨2026, 3, 1⟩ true .ja false 0 = some 72673 ∧
    einkommensschaden ⟨2026, 3, 1⟩ true .ja false 72673 = some 0 ∧
    einkommensschaden ⟨2026, 3, 1⟩ false .ja false 0 = some 0 ∧
    ausbildung ⟨2026, 3, 1⟩ true .ja false 41 false = some 0 ∧
    ausbildung ⟨2026, 3, 1⟩ true .ja false 42 false = some 43604 ∧
    ausbildung ⟨2026, 3, 1⟩ true .ja true 0 false = some 43604 ∧
    ausbildung ⟨2026, 3, 1⟩ true .nein true 0 false = some 0 ∧
    ausbildung ⟨2026, 3, 1⟩ true .offen true 0 false = none ∧
    ausbildung ⟨2026, 3, 1⟩ true .ja true 0 true = some 0 := by decide

/-- § 13c: ein Anspruch gegen einen anderen Staat schließt aus, gleich wie die Wertungen stehen. -/
theorem anderer_staat_schliesst_aus (s : Datum) (k st : Bool) (b o : Wertung) (h : Datum.lt s neuAb = false) :
    leistung13c s k st b o true = some .nein := by
  simp [leistung13c, h]

example : leistung13c ⟨2026, 3, 1⟩ false false .offen .offen true = some .nein :=
  anderer_staat_schliesst_aus _ _ _ _ _ (by decide)

/-- § 13c Abs 1 und 2: Abs 1 nur ohne österreichische Staatsbürgerschaft, Abs 2 auch mit ihr. -/
theorem nur_ohne_staatsbuergerschaft :
    leistung13c ⟨2026, 3, 1⟩ false true .ja .ja false = some .nein ∧
    leistung13c ⟨2026, 3, 1⟩ false false .ja .ja false = some .ja ∧
    leistung13c ⟨2026, 3, 1⟩ true true .nein .ja false = some .ja ∧
    leistung13c ⟨2024, 7, 5⟩ false false .ja .ja false = none := by decide

/-- § 13a Abs 5 Satz 2: Die angefangenen Monate sind die vollen oder einer mehr. -/
theorem angefangene_mindestens (m : Monate) : m.volle ≤ m.angefangene ∧ m.angefangene ≤ m.volle + 1 := by
  unfold Monate.angefangene; split <;> omega

end AustrianLawLean.OFG.Haftentschaedigung
