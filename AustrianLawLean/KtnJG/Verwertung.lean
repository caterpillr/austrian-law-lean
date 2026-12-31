import AustrianLawLean.KtnJG.Pacht

/-!
# Kärntner Jagdgesetz 2000: Verwertung der Gemeindejagd (§§ 24 bis 35)

Fassung (RIS, Gesetzesnummer 20000013, Stand 31. Dezember 2026): § 24 (LKT40004195), § 25 (LKT40009352, seit 1. Jänner 2014),
§ 26 (LKT40004197), § 27 (LKT40004198), § 28 (LKT40004199), § 29 (LKT40009353, seit 1. Jänner 2014), § 30 (LKT40004201),
§ 31 (LKT40004202), § 32 (LKT40020190, seit 18. März 2025), § 33 (LKT40020191, seit 18. März 2025), § 34 (LKT40012028, seit
1. März 2018), § 35 (LKT40020192, seit 18. März 2025; der Höchstbetrag der verfallenden Anteile auch in der Fassung
LKT40015327 ab 23. Jänner 2021).

## Geltungsbeginn

Vor dem Beginn der modellierten Fassung ist das Ergebnis `none` oder `offen`: §§ 25 und 29 seit 1. Jänner 2014, § 34 seit
1. März 2018, §§ 32 und 33 seit 18. März 2025. Die §§ 24, 26 bis 28, 30 und 31 gelten unverändert seit 6. Mai 2000; Fristen
mit einem Tag vor 2000 sind `offen`. Ältere Fassungen sind nicht modelliert (§ 35 Abs 4 ausgenommen).

## Lesarten und Annahmen

* **§ 28 Abs 2:** ‚entweder die Voraussetzungen des § 18 Abs. 1 lit. b und Abs. 1a oder des § 18 Abs. 2 letzter Satz‘ — zwei
  Wege, jeder genügt. Der zweite Weg steht nur Drittstaatsangehörigen offen, weil § 18 Abs 2 letzter Satz nur von ihnen spricht,
  und verlangt ‚zusätzlich‘ auch § 18 Abs 1 lit b.
* **§ 33 Abs 4:** Wer der bisherige Pächter ist, ist als Fall der lit a von der Staatsangehörigkeit ausgenommen, auch wenn die
  Eigentümer nach lit c zustimmen.
* **§ 35 Abs 4:** Der Höchstbetrag richtet sich nach dem Tag der Feststellung des Anteils. Eine Übergangsregel nennt das Gesetz
  an der Stelle nicht; nach dem Jagdjahr gerechnet könnte für 2024 noch die alte Grenze gelten.
* **§ 35 Abs 4, ‚Anteile am Pachtzins‘:** Abs 2 teilt Pachtzins und sonstige Erträge gemeinsam auf, Abs 4 nennt nur den
  Pachtzins. Ob sonstige Erträge zur Verfallsgrenze zählen, ist offen; gehen beide Lesarten auseinander, ist das Ergebnis `none`.
* **§ 32:** ‚Laufzeit von zumindest drei Monaten über das Vertragsende hinaus‘ und die Rückstellung ‚vier Wochen nach Ablauf
  der Pachtzeit‘ stehen nebeneinander: Abs 1 folgt die Sicherheit (bis Laufzeitende beim Bürgermeister), Abs 5 die Kaution.
* **Fristen:** Zahlungen und Leistungen, auch die der Eigentümer nach § 35 Abs 5 und 6 (Lesart), nach § 903 ABGB und Art 5
  EuFrÜb (`Fristfunktion.zivilrecht`);
  Anbringen und Fristen von Gemeinde und Behörde nach `Grundlagen.GrundverkehrFrist`; die zurückberechnete Frist des § 26 ist
  zwischen dem rechnerischen Tag und dem Werktag davor offen.

## Befunde

* **Vertragsmuster und Versteigerungsbedingungen (LGBl Nr 32/2006, zuletzt LGBl Nr 51/2020).** Die Bedingungen der Anlage 3 nennen
  in Z 8 die Kaution „bei der Bezirksverwaltungsbehörde“, in barem Geld, Sparbuch oder Garantiebrief; § 32 Abs 1 in der Fassung
  seit 18. März 2025 verlangt den Erlag bei der Gemeinde als Sparbuch oder Bankgarantie. Die Funktionen folgen dem Gesetz.
  Die Muster lassen den Vertrag beim Kündigungsgrund der Flächenänderung einen anderen Bruchteil festsetzen und schließen
  weitere Kündigungs- und Auflösungsgründe aus (Punkt XI).
* **§ 33 Abs 6 ist nach dem Wortlaut mehrdeutig.** Zwei verneinte Ausnahmen sind mit ‚oder‘ verbunden: ‚nicht in einer
  unterschiedlichen Beurteilung … § 18 Abs. 1a haben, oder die nicht ausschließlich in Verfahrensmängeln liegen‘. Wörtlich genügt
  eine der beiden, um zu versteigern; liest man ‚weder … noch‘, braucht es beide. Beruht die Versagung nur auf der
  Wohnsitzfrage oder nur auf Verfahrensmängeln, ist das Ergebnis offen; bei anderen Gründen ist zu versteigern (`beide_lesarten_einig`, `ktnjg_lesarten_verschieden`). Wörtlich gelesen bliebe von beiden Ausnahmen nur der Fall, dass die
  Versagung zugleich auf der Wohnsitzfrage beruht und ausschließlich Verfahrensmängel betrifft, was sich kaum vorstellen lässt.
* **§ 32 Abs 3** verbindet ebenfalls zwei Voraussetzungen mit ‚oder‘ (Zuständigkeit von Gericht oder Schlichtungsstelle,
  Zustimmung des Erlegers); liegt nur eine vor, ist offen, ob die Behörde verfügt.

## Rechtsprechung

* VwGH 11. 4. 2022, Ra 2022/03/0013, ECLI:AT:VWGH:2022:RA2022030013.L01 und .L02: Interesse am geordneten Jagdbetrieb und kein
  Widerspruch zur Land- und Forstwirtschaft müssen zusammen vorliegen, von lit a, b oder c genügt eine; aus Zustimmungen nach
  lit c folgt kein Vorrang dieses Bewerbers.
* VwGH 8. 11. 2023, Ro 2022/03/0054, ECLI:AT:VWGH:2023:RO2022030054.J01: Es gibt zwei gleichwertige Wege für den Beschluss auf
  freihändige Verpachtung: nach lit a oder b mit Zustimmung des Jagdverwaltungsbeirats und Genehmigung der
  Bezirksverwaltungsbehörde, oder nach lit c mit Zustimmung der Eigentümer. Zwischen lit a, b und c besteht keine Reihung.
* ECLI:AT:VWGH:2023:RO2022030054.J02: Ohne Zustimmung des Jagdverwaltungsbeirats wird der Beschluss des Gemeinderats unwirksam; sie
  muss nicht erst nach dem Beschluss erteilt werden, aber dem Inhalt des Beschlusses entsprechen.
* ECLI:AT:VWGH:2023:RO2022030054.J03: Zum Krnt JagdG 1961 entschieden: Nach rechtskräftiger Genehmigung kann der Gemeinderat den
  Beschluss nicht zurücknehmen; der VwGH überträgt das auf das geltende Gesetz.
* ECLI:AT:VWGH:2023:RO2022030054.J04: Bei lit c ist die Bezirksverwaltungsbehörde für eine Genehmigung nicht zuständig.
* ECLI:AT:VWGH:2023:RO2022030054.J05: Beim Beschluss des Gemeinderats gilt nicht das AVG, sondern die Gemeindeordnung.

## Nicht modelliert

* Die Muster der Landesregierung (§ 28 Abs 10) und der Ablauf der Niederschrift.
* Der Ausspruch des Zustimmungsverzichts vor dem Gemeindeamt (§ 33 Abs 3) über die Zählung der Zustimmenden hinaus.
* Die Einbringung rückständiger Beträge im Verwaltungsweg (§ 35 Abs 7).
* Ein Abgang im Haushalt (§ 35 Abs 2 letzter Satz) wird nicht berechnet; er wird wie der Zins aufgeteilt.

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000013/p24/abs2: Zuständigkeit des Gemeinderats (siehe Rechtsprechung).
* @nicht-modelliert 20000013/p34/abs4: Kostentragung durch die Gemeinde ohne Voraussetzung.
* @nicht-modelliert 20000013/p28/abs10: Verordnungsermächtigung für Muster.
* @nicht-modelliert 20000013/p28/abs1: Wer die Versteigerung durchführt; ohne eigene Rechtsfolge.
* @nicht-modelliert 20000013/p28/abs3: Ablauf und Niederschrift.
* @nicht-modelliert 20000013/p28/abs7: Niederschrift.
* @nicht-modelliert 20000013/p28/abs8/satz2: Verlesen und Unterfertigen der Niederschrift.
* @nicht-modelliert 20000013/p32/abs2: Zweck der Kaution; die Rechtsfolgen stehen in den Abs 1 und 3 bis 5.
* @nicht-modelliert 20000013/p35/abs7: Verweis auf den Verwaltungsweg.
-/

-- Modultabelle: §§ 24 bis 35 Kärntner Jagdgesetz 2000 (Verwertung der Gemeindejagd) | `ktnjg_lesarten_verschieden`, `zwei_drittel_genuegen`

namespace AustrianLawLean.KtnJG.Verwertung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist behoerdenfrist)
open AustrianLawLean.KtnJG.Pacht (inkrafttreten2025 Bewerber geeignet)

/-- Ist eine Zahlung oder Leistung am Tag `tag` bis zum rechnerischen Ende `ende` rechtzeitig (§ 903 ABGB, Art 5 EuFrÜb)? -/
def leistungRechtzeitig (ende tag : Datum) : Wertung :=
  if ende.jahr < 2000 then .offen else
  (Fristfunktion.zivilrecht.ende (argKalender .offen) ende.toTag).rechtzeitig tag.toTag

/-! ## Art der Verwertung und Versteigerung (§§ 24 bis 30) -/

/-- Zugang und Postaufgabe zusammen: Ist der Zugang rechtzeitig, `ja`. Sonst ist bei einer nicht sicher verspäteten
    Postaufgabe `offen`, ob der Postlauf mitzählt; ohne Post oder bei verspäteter Aufgabe gilt der Zugang. -/
def postlauf (zugang : Wertung) (aufgabe : Option Wertung) : Wertung :=
  match zugang, aufgabe with
  | .ja, _ => .ja
  | w, none => w
  | w, some .nein => w
  | _, some _ => .offen

/-- § 24 Abs 1: Versteigert werden darf, wenn die Verpachtung aus freier Hand nicht zustande kommt, unzulässig ist oder nicht
    genehmigt wird.
    @key 20000013/p24/abs1 -/
def versteigerungErlaubt (nichtZustande unzulaessig nichtGenehmigt : Bool) : Bool := nichtZustande || unzulaessig || nichtGenehmigt

/-- § 25 Abs 1: Was die Versteigerungs- und Pachtbedingungen insbesondere enthalten müssen. -/
inductive Angabe where
  | jagdgebiet | beschreibungUndGroesse | pachtzins | bewerberUndPaechter | ausrufungspreis | vadium | kaution
  | jagdschutzorgane | jagderlaubnisscheine | hundehaltung | schadenersatz
  deriving DecidableEq, Repr

/-- Alle Pflichtangaben. -/
def pflichtangaben : List Angabe :=
  [.jagdgebiet, .beschreibungUndGroesse, .pachtzins, .bewerberUndPaechter, .ausrufungspreis, .vadium, .kaution,
    .jagdschutzorgane, .jagderlaubnisscheine, .hundehaltung, .schadenersatz]

/-- § 25 Abs 1: Die fehlenden Pflichtangaben.
    @key 20000013/p25/abs1 -/
def fehlende (enthalten : List Angabe) : List Angabe := pflichtangaben.filter (fun a => !enthalten.contains a)

/-- § 25 Abs 2: Gelten die Bedingungen am Tag `tag` als genehmigt, weil die Behörde nicht binnen sechs Wochen nach Einlangen des
    vollständigen Antrags entschieden hat? Eine spätere Entscheidung beseitigt den Fristablauf nicht.
    @key 20000013/p25/abs2 -/
def bedingungenGenehmigtDurchFristablauf (einlangen : Datum) (entschieden : Option Datum) (tag : Datum) : Wertung :=
  if Datum.lt einlangen ⟨2014, 1, 1⟩ then .offen else
  Pacht.behoerdeSaeumig einlangen (Datum.plusTage einlangen 42) entschieden tag

/-- § 25 Abs 3: Die genehmigten Bedingungen liegen von der Kundmachung bis zum Versteigerungstermin auf.
    @key 20000013/p25/abs3 -/
def liegtAuf (kundmachung termin tag : Datum) : Bool := Datum.le kundmachung tag && Datum.le tag termin

/-- § 26 Abs 1: Wurde mindestens sechs Wochen vor dem Versteigerungstermin kundgemacht? Fällt der rechnerische Tag auf einen
    freien Tag, ist zwischen ihm und dem Werktag davor offen.
    @key 20000013/p26/abs1 -/
def rechtzeitigKundgemacht (termin kundmachung : Datum) : Wertung :=
  if termin.jahr < 2000 then .offen else
  (Fristfunktion.rueckwaerts.ende (argKalender .offen) (termin.toTag - 42)).rechtzeitig kundmachung.toTag

/-- § 26 Abs 2: Die Angaben der Kundmachung.
    @key 20000013/p26/abs2 -/
def kundmachungVollstaendig (gebiet groesse dauer ortUndZeit abschuss ausrufungspreis vadium : Bool) : Bool :=
  gebiet && groesse && dauer && ortUndZeit && abschuss && ausrufungspreis && vadium

/-- § 27: Das Vadium ist mindestens in Höhe des Ausrufungspreises festzusetzen und darf das Doppelte nicht übersteigen
    (Beträge in Cent).
    @key 20000013/p27 -/
def vadiumZulaessig (ausrufungspreis vadium : Nat) : Bool := decide (ausrufungspreis ≤ vadium ∧ vadium ≤ 2 * ausrufungspreis)

/-- § 28 Abs 2: Sind die Voraussetzungen für die Zulassung als Bieter erfüllt? Vadium erlegt und entweder die Voraussetzungen des § 18 Abs 1 lit b und Abs 1a oder, nur
    für Drittstaatsangehörige, die des § 18 Abs 2 letzter Satz (lit b und zusätzlich der Eignungsnachweis). Jagdgesellschaften
    und andere juristische Personen weisen zusätzlich § 18 Abs 4 bzw. Abs 3 nach (`weitere`).
    @key 20000013/p28/abs2 -/
def bieterVoraussetzungenErfuellt (vadiumErlegt jagdkarteDreiJahre ewrOderOesterreich : Bool) (wohnsitz eignungsnachweis weitere : Wertung) :
    Wertung :=
  Wertung.und (Wertung.ofBool (vadiumErlegt && jagdkarteDreiJahre)) <|
  Wertung.und (Wertung.oder wohnsitz (Wertung.und (Wertung.ofBool (!ewrOderOesterreich)) eignungsnachweis)) weitere

/-- § 28 Abs 4: Die Versteigerung ist zu schließen, wenn fünf Minuten nach der zweiten Aufforderung kein höheres Anbot
    abgegeben wurde.
    @key 20000013/p28/abs4 -/
def zuSchliessen (minutenNachZweiterAufforderung : Nat) (hoeheresAnbot : Bool) : Bool :=
  !hoeheresAnbot && decide (5 ≤ minutenNachZweiterAufforderung)

/-- Wem der Vorzug gebührt. -/
inductive Vorzug where
  | erster | zweiter | los
  deriving DecidableEq, Repr

/-- § 28 Abs 5: Gleichzeitige gleiche Anbote, die nicht mehr übersteigert werden: Österreicher und Gleichgestellte (EWR, EU)
    gehen Drittstaatsangehörigen vor, sonst entscheidet das Los.
    @key 20000013/p28/abs5 -/
def gleichzeitigesAnbot (ersterEwr zweiterEwr : Bool) : Vorzug :=
  match ersterEwr, zweiterEwr with
  | true, false => .erster
  | false, true => .zweiter
  | _, _ => .los

/-- § 28 Abs 6: Ergebnislos, wenn der Ausrufungspreis nicht erreicht wird und sich trotz dreimaligen Ausrufs niemand meldet.
    @key 20000013/p28/abs6 -/
def ergebnislos (ausrufe : Nat) (bieterGemeldet : Bool) : Bool := decide (3 ≤ ausrufe) && !bieterGemeldet

/-- § 28 Abs 8 und 9: Bekommt der Bieter das Vadium zurück? Wer nicht zum Zug kam, gegen Bestätigung sofort (`ja`). Der Ersteher
    nach fristgerechtem Ersatz der Kosten und fristgerechtem Erlag des ersten Pachtzinses, ohne Anrechnung (`ja`). Sonst nennt
    das Gesetz keine Rückgabe und keinen Verfall (`offen`).
    @key 20000013/p28/abs8/satz1
    @key 20000013/p28/abs9 -/
def vadiumZurueck (ersteher kostenFristgerechtErsetzt ersterZinsFristgerechtErlegt angerechnetMitZustimmung : Bool) : Wertung :=
  if !ersteher || (kostenFristgerechtErsetzt && ersterZinsFristgerechtErlegt && !angerechnetMitZustimmung) then .ja else .offen

/-- Ein Bieter, der sein Anbot auf das Meistbot ergänzt. -/
structure Nachruecker where
  /-- Sein Anbot bei der Versteigerung in Cent. -/
  anbot : Nat
  /-- Österreichische, EWR- oder EU-Staatsangehörigkeit. -/
  ewr : Bool
  deriving DecidableEq, Repr

/-- § 29 Abs 3 Sätze 2 und 3: Vorrang unter zwei Bietern, die ergänzen: zuerst das höhere Anbot der Versteigerung, dann die
    Staatsangehörigkeit, sonst das Los.
    @key 20000013/p29/abs3 -/
def vorrang (a b : Nachruecker) : Vorzug :=
  if b.anbot < a.anbot then .erster
  else if a.anbot < b.anbot then .zweiter
  else gleichzeitigesAnbot a.ewr b.ewr

/-- § 29 Abs 3 letzter Satz: Fehlt jedem der Bieter, die ergänzt haben, die Eignung, ist neuerlich zu versteigern. Ohne solche
    Bieter ist die Eingabe leer und das Ergebnis `none`.
    @key 20000013/p29/abs3 -/
def neuerlichZuVersteigern (eignungen : List Wertung) : Option Wertung :=
  match eignungen with
  | [] => none
  | _ => some (Wertung.nicht (eignungen.foldl Wertung.oder .nein))

/-- § 29 Abs 2: Genehmigt wird, wenn bei Versteigerung und Vertrag das Gesetz eingehalten wurde und der Pächter geeignet ist.
    @key 20000013/p29/abs2 -/
def zuschlagZuGenehmigen (eingehalten eignung : Wertung) : Wertung := Wertung.und eingehalten eignung

/-- § 29 Abs 1: Der Bürgermeister legt Vertrag, Niederschrift, Bedingungen und Kundmachungsnachweis vor.
    @key 20000013/p29/abs1 -/
def vorlageVollstaendig (vertrag niederschrift bedingungen kundmachungsnachweis : Bool) : Bool :=
  vertrag && niederschrift && bedingungen && kundmachungsnachweis

/-- Wer die Jagd während eines Beschwerdeverfahrens ausübt. -/
inductive Uebergangsausuebung where
  | einstweiligerPaechter | jagdverwalter | keineBesondereRegel
  deriving DecidableEq, Repr

/-- § 29 Abs 4 und 5: Beschwerde gegen die Genehmigung (oder den Zuschlag an einen anderen Bieter) macht den genehmigten
    Ersteher zum einstweiligen Pächter; Beschwerde gegen die Versagung bringt einen Jagdverwalter.
    @key 20000013/p29/abs4
    @key 20000013/p29/abs5 -/
def waehrendBeschwerde (genehmigt beschwerde : Bool) : Uebergangsausuebung :=
  if !beschwerde then .keineBesondereRegel else if genehmigt then .einstweiligerPaechter else .jagdverwalter

/-- § 30: Nach ergebnisloser Versteigerung beschließt der Gemeinderat längstens binnen zwei Wochen. `beschluss` ist der Tag des
    Beschlusses.
    @key 20000013/p30 -/
def beschlussNachErgebnisloserVersteigerung (versteigerung beschluss : Datum) : Wertung :=
  behoerdenfrist versteigerung (Datum.plusTage versteigerung 14) beschluss

/-! ## Pachtzins nach dem Vertragsmuster -/

/-- Muster der Jagdpachtverträge (Anlage 1 und 2 zur Verordnung der Landesregierung, III Abs 2), *LGBl Nr 32/2006 in der Fassung
LGBl Nr 51/2020*: Der erste Pachtzins ist längstens zwei Wochen nach Genehmigung des Vertrages, in der Folge innerhalb der
ersten zwei Wochen des Jagdjahres (ab 1. Jänner), abzugsfrei zu zahlen. `genehmigt` ist der Tag der Genehmigung. -/
def ersterPachtzinsRechtzeitig (genehmigt zahlung : Datum) : Wertung :=
  leistungRechtzeitig (Datum.plusTage genehmigt 14) zahlung

/-- Muster wie oben: Der Pachtzins der weiteren Jagdjahre ist innerhalb der ersten zwei Wochen des Jagdjahres zu zahlen. -/
def pachtzinsRechtzeitig (jahr : Nat) (zahlung : Datum) : Wertung :=
  leistungRechtzeitig ⟨jahr, 1, 14⟩ zahlung

example : ersterPachtzinsRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧ ersterPachtzinsRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein ∧
    pachtzinsRechtzeitig 2027 ⟨2027, 1, 14⟩ = .ja ∧ pachtzinsRechtzeitig 2027 ⟨2027, 1, 15⟩ = .nein := by decide +kernel

/-! ## Kosten und Kaution (§§ 31 und 32) -/

/-- § 31: Der Pächter ersetzt die Verpachtungskosten binnen zwei Wochen nach Rechtskraft der Genehmigung.
    @key 20000013/p31 -/
def kostenErsatzRechtzeitig (rechtskraft zahlung : Datum) : Wertung :=
  leistungRechtzeitig (Datum.plusTage rechtskraft 14) zahlung

/-- § 32 Abs 1 Sätze 1 und 2: Rechnerisches Ende der Frist zum Erlag der Kaution: zwei Wochen nach der Genehmigung, wenn diese
    innerhalb der Pachtdauer liegt, zwei Wochen nach Beginn, wenn sie davor liegt. Danach nennt das Gesetz keine Frist (`none`).
    @key 20000013/p32/abs1 -/
def kautionsEnde (genehmigung beginn ende : Datum) : Option Datum :=
  if Datum.lt genehmigung inkrafttreten2025 then none
  else if Datum.lt genehmigung beginn then some (Datum.plusTage beginn 14)
  else if Datum.le genehmigung ende then some (Datum.plusTage genehmigung 14)
  else none

/-- Die Sicherheit für die Kaution. -/
inductive Kautionsform where
  | sparbuch | bankgarantie | bargeld
  deriving DecidableEq, Repr

/-- § 32 Abs 1 Satz 3: Entspricht die Kaution der Form? Sparbuch oder Bankgarantie eines in Österreich berechtigten
    Kreditinstituts über mindestens den Jagdpachtzins (Cent), Laufzeit mindestens drei Monate über das Vertragsende hinaus, zugunsten des Verpächters.
    Lesart: Das Gesetz sagt ‚in Höhe des Jagdpachtzinses‘; ein höherer Betrag genügt hier auch.
    `none` vor dem 18. März 2025.
    @key 20000013/p32/abs1 -/
def kautionEntspricht (tag : Datum) (form : Kautionsform) (institutBerechtigt : Bool) (betrag zins : Nat)
    (laufzeitBis vertragsende : Datum) (zugunstenVerpaechter : Bool) : Option Bool :=
  if Datum.lt tag inkrafttreten2025 then none
  else some ((form != .bargeld) && institutBerechtigt && decide (zins ≤ betrag) &&
    Datum.le (Datum.plusMonate vertragsende 3) laufzeitBis && zugunstenVerpaechter)

/-- § 32 Abs 3: Verfügt die Behörde über die Inanspruchnahme mit Bescheid? Das Gesetz verbindet zwei Voraussetzungen mit ‚oder‘;
    liegt nur eine vor, ist offen.
    @key 20000013/p32/abs3 -/
def behoerdeVerfuegt (gerichtOderSchlichtungsstelle erlegerStimmtZu : Bool) : Wertung :=
  if !gerichtOderSchlichtungsstelle && !erlegerStimmtZu then .ja
  else if gerichtOderSchlichtungsstelle && erlegerStimmtZu then .nein
  else .offen

/-- § 32 Abs 4: Sinkt die Kaution infolge ihrer Verwendung unter den jährlichen Pachtzins, ist sie binnen zwei Wochen nach
    Aufforderung auf die ursprüngliche Höhe zu ergänzen. Gibt den Betrag in Cent an. Sinkt sie aus anderem Grund oder reicht sie,
    nennt der Absatz keine Ergänzung (`none`).
    @key 20000013/p32/abs4 -/
def zuErgaenzen (durchVerwendung : Bool) (urspruenglich bestand zins : Nat) : Option Nat :=
  if durchVerwendung && decide (bestand < zins) then some (urspruenglich - bestand) else none

/-- § 32 Abs 4: Ist die Ergänzung rechtzeitig?
    @key 20000013/p32/abs4 -/
def ergaenzungRechtzeitig (aufforderung erlag : Datum) : Wertung :=
  if Datum.lt aufforderung inkrafttreten2025 then .offen else leistungRechtzeitig (Datum.plusTage aufforderung 14) erlag

/-- § 32 Abs 5: Die Kaution ist vier Wochen nach Ablauf der Pachtzeit zurückzustellen, wenn die Verpflichtungen erfüllt sind.
    Ohne Erfüllung sagt der Absatz nichts (`none`).
    @key 20000013/p32/abs5 -/
def rueckgabeRechtzeitig (pachtende rueckgabe : Datum) (erfuellt : Bool) : Option Wertung :=
  if erfuellt && Datum.le inkrafttreten2025 pachtende then some (leistungRechtzeitig (Datum.plusTage pachtende 28) rueckgabe)
  else none

/-! ## Verpachtung aus freier Hand (§ 33) -/

/-- Die Zählung der Eigentümer (§ 33 Abs 9): nur jagdlich nutzbare Grundstücke, auf denen die Jagd nicht ruht. -/
structure Eigentuemerstand where
  /-- Zahl dieser Eigentümer. -/
  eigentuemer : Nat
  /-- Davon zustimmend (wer nicht persönlich vor dem Gemeindeamt widerspricht, gilt als zustimmend). -/
  zustimmende : Nat
  /-- Jagdlich nutzbare Fläche im Gemeindegebiet. -/
  flaeche : Nat
  /-- Davon die Fläche der Zustimmenden. -/
  flaecheZustimmende : Nat
  deriving DecidableEq, Repr

/-- § 33 Abs 1 lit c, Abs 3 und 9: Stimmen mindestens zwei Drittel der Eigentümer zu, die zugleich mindestens zwei Drittel der
    Flächen haben? Unmögliche Zählungen (mehr Zustimmende als Eigentümer, keine Eigentümer) ergeben `none`.
    @key 20000013/p33/abs1
    @key 20000013/p33/abs3
    @key 20000013/p33/abs9 -/
def eigentuemerZustimmung (s : Eigentuemerstand) : Option Bool :=
  if s.eigentuemer = 0 ∨ s.eigentuemer < s.zustimmende ∨ s.flaeche < s.flaecheZustimmende then none
  else some (decide (2 * s.eigentuemer ≤ 3 * s.zustimmende ∧ 2 * s.flaeche ≤ 3 * s.flaecheZustimmende))

/-- § 33 Abs 3: Wer nicht persönlich vor dem Gemeindeamt widerspricht, gilt als zustimmend. Das setzt die nachweisliche
    Verständigung mit Pachtwerber, Zins, Dauer, angemessener Frist und Hinweis auf diese Folge voraus; ohne sie `none`.
    @key 20000013/p33/abs3 -/
def zustimmendeAusWiderspruechen (ordnungsgemaessVerstaendigt : Bool) (eigentuemer widersprechende : Nat) : Option Nat :=
  if ordnungsgemaessVerstaendigt && decide (widersprechende ≤ eigentuemer) then some (eigentuemer - widersprechende) else none

/-- Die Voraussetzungen des § 33 Abs 1. -/
structure FreieHand where
  /-- Die Verpachtung liegt im Interesse eines geordneten Jagdbetriebs. -/
  geordneterBetrieb : Wertung := .offen
  /-- Der gebotene Pachtzins ist im Vergleich unverhältnismäßig niedrig (§ 33 Abs 1a). -/
  zinsUnverhaeltnismaessigNiedrig : Wertung := .offen
  /-- Sonstiger Widerspruch zu den Interessen der Land- und Forstwirtschaft. -/
  sonstigerWiderspruch : Wertung := .offen
  /-- Der Pächter ist nach § 18 geeignet (`Pacht.geeignet`). -/
  eignung : Wertung := .offen
  /-- lit a: Vergabe an den bisherigen Pächter. -/
  bisherigerPaechter : Bool
  /-- lit b: Der Pächter erfüllt § 18 Abs 1a. -/
  wohnsitzErfuellt : Wertung := .offen
  /-- lit c: Zustimmung der Eigentümer (`eigentuemerZustimmung`). -/
  eigentuemerZugestimmt : Bool
  /-- Österreichische, EWR- oder EU-Staatsangehörigkeit (oder juristische Person mit Hauptniederlassung dort). -/
  ewr : Bool
  deriving DecidableEq, Repr

/-- § 33 Abs 1 und 1a: Ein Widerspruch zu den Interessen der Land- und Forstwirtschaft liegt insbesondere bei einem
    unverhältnismäßig niedrigen Zins vor.
    @key 20000013/p33/abs1a -/
def widerspruch (f : FreieHand) : Wertung := Wertung.oder f.zinsUnverhaeltnismaessigNiedrig f.sonstigerWiderspruch

/-- § 33 Abs 4: Außer im Fall der lit a nur an Österreicher und Gleichgestellte.
    @key 20000013/p33/abs4 -/
def staatsangehoerigkeitPasst (f : FreieHand) : Bool := f.bisherigerPaechter || f.ewr

/-- § 33 Abs 1 und 4 und § 18: Liegen die Voraussetzungen der freihändigen Verpachtung an diesen Bewerber vor? Die Zustimmung
    des Beirats oder der Eigentümer und der Beschluss kommen dazu (`zustimmungLiegtVor`). `none` vor dem 18. März 2025.
    @key 20000013/p33/abs1 -/
def freieHandVoraussetzungen (tag : Datum) (f : FreieHand) : Option Wertung :=
  if Datum.lt tag inkrafttreten2025 then none
  else some <|
    Wertung.und f.geordneterBetrieb <|
    Wertung.und f.eignung <|
    Wertung.und (Wertung.nicht (widerspruch f)) <|
    Wertung.und (Wertung.oder (Wertung.ofBool (f.bisherigerPaechter || f.eigentuemerZugestimmt)) f.wohnsitzErfuellt) <|
    Wertung.ofBool (staatsangehoerigkeitPasst f)

/-- § 33 Abs 2 und VwGH Ro 2022/03/0054: Liegt die Zustimmung vor, die der Beschluss des Gemeinderats auf freihändige
    Verpachtung braucht? Ohne lit c die des Jagdverwaltungsbeirats, bei lit c die der Eigentümer. Weitere Voraussetzungen des
    Beschlusses prüft die Funktion nicht.
    @key 20000013/p33/abs2 -/
def zustimmungLiegtVor (nachLitC beiratZugestimmt eigentuemerZugestimmt : Bool) : Bool :=
  if nachLitC then eigentuemerZugestimmt else beiratZugestimmt

/-- Ausgewiesene Entfaltung von § 33 Abs 1: Für den bisherigen Pächter ändert die Zustimmung der Eigentümer an den
    Voraussetzungen nichts, weil lit a schon genügt. Dass Zustimmungen nach lit c für einen anderen Bewerber diesem keinen
    Vorrang geben (Rechtsprechung im Kopf), bildet der Satz nicht ab: Das Modell prüft jeden Bewerber für sich. -/
theorem ohne_rangfolge (tag : Datum) (f : FreieHand) (h : f.bisherigerPaechter = true) (e : Bool) :
    freieHandVoraussetzungen tag { f with eigentuemerZugestimmt := e } = freieHandVoraussetzungen tag f := by
  simp [freieHandVoraussetzungen, widerspruch, staatsangehoerigkeitPasst, h]

/-- § 33 Abs 2 Satz 3: Für den Beschluss, **nicht** freihändig zu verpachten, braucht es nach Zustimmung des Beirats oder im
    Fall der lit c eine Mehrheit von zwei Dritteln der abgegebenen Stimmen. Ohne beides nennt das Gesetz die Mehrheit hier nicht
    (`none`), ebenso bei unmöglicher Stimmzahl.
    @key 20000013/p33/abs2 -/
def gegenFreieHandBeschlossen (beiratDafuerOderLitC : Bool) (dagegen abgegeben : Nat) : Option Bool :=
  if !beiratDafuerOderLitC ∨ abgegeben = 0 ∨ abgegeben < dagegen then none
  else some (decide (2 * abgegeben ≤ 3 * dagegen))

/-- § 33 Abs 5 und VwGH Ro 2022/03/0054: Braucht der Beschluss die Genehmigung der Bezirksverwaltungsbehörde? Nur bei lit a
    und b. -/
def bvbGenehmigungNoetig (nachLitC : Bool) : Bool := !nachLitC

/-- Ausgewiesene Entfaltung (ECLI:AT:VWGH:2023:RO2022030054.J01 und .J04): Ohne lit c ersetzt die Zustimmung der Eigentümer den Beirat nicht, und der
    Beschluss braucht die Genehmigung der Bezirksverwaltungsbehörde; bei lit c braucht es weder den Beirat noch die Genehmigung.
    @key 20000013/p33/abs5 -/
theorem ktnjg_zwei_wege (beirat eigentuemer : Bool) :
    zustimmungLiegtVor false beirat eigentuemer = beirat ∧ bvbGenehmigungNoetig false = true ∧
    zustimmungLiegtVor true beirat eigentuemer = eigentuemer ∧ bvbGenehmigungNoetig true = false := by
  simp [zustimmungLiegtVor, bvbGenehmigungNoetig]

/-- § 33 Abs 5: Sind Einwendungen der Eigentümer binnen zwei Wochen nach Anschlag rechtzeitig? `eingang` ist der Tag des
    Einlangens beim Gemeindeamt, `aufgabePost` der Tag der Postaufgabe, falls mit der Post gesendet wurde. Ging das Schreiben
    rechtzeitig ein, `ja`. Wurde es rechtzeitig aufgegeben und kam zu spät an, ist `offen`: Ob der Postlauf nicht mitzählt (§ 33
    Abs 3 AVG), sagt das Gesetz nicht. Vor dem 18. März 2025 `offen`; das Frühjahr 2020 (COVID-19-VwBG) fällt damit nicht in
    diese Fassung.
    @key 20000013/p33/abs5 -/
def einwendungRechtzeitig (anschlag eingang : Datum) (aufgabePost : Option Datum := none) : Wertung :=
  if Datum.lt anschlag inkrafttreten2025 then .offen else
  let ende := Datum.plusTage anschlag 14
  postlauf (antragsfrist anschlag ende eingang) (aufgabePost.map (antragsfrist anschlag ende))

/-- § 33 Abs 5 letzter Satz: Beschwerde gegen die Genehmigung steht nur Eigentümern zu, die fristgerecht Einwendungen erhoben
    haben.
    @key 20000013/p33/abs5 -/
def beschwerdeBefugt (eigentuemer : Bool) (einwendungImFenster : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool eigentuemer) einwendungImFenster

/-- § 33 Abs 6: Ist nach der versagten Genehmigung die öffentliche Versteigerung anzuordnen? Die Eingaben sind die Gründe der
    Versagung: eine unterschiedliche Beurteilung des § 18 Abs 1a; ausschließlich Verfahrensmängel. Liegt genau einer vor, lassen
    sich die beiden mit ‚oder‘ verbundenen Verneinungen verschieden lesen.
    @key 20000013/p33/abs6 -/
def versteigerungNachVersagung (grundWohnsitzbeurteilung nurVerfahrensmaengel : Bool) : Wertung :=
  if !grundWohnsitzbeurteilung && !nurVerfahrensmaengel then .ja
  else if grundWohnsitzbeurteilung && nurVerfahrensmaengel then .nein
  else .offen

/-- Lesart ‚oder‘ wörtlich: Eine der beiden Verneinungen genügt. -/
def versteigerungWoertlich (grundWohnsitzbeurteilung nurVerfahrensmaengel : Bool) : Bool :=
  !grundWohnsitzbeurteilung || !nurVerfahrensmaengel

/-- Lesart ‚weder … noch‘: Beide Verneinungen nötig. -/
def versteigerungWederNoch (grundWohnsitzbeurteilung nurVerfahrensmaengel : Bool) : Bool :=
  !grundWohnsitzbeurteilung && !nurVerfahrensmaengel

/-- Wo beide Lesarten dasselbe sagen, sagt es auch das Modell; sonst ist das Ergebnis offen. -/
theorem beide_lesarten_einig (a b : Bool) :
    versteigerungNachVersagung a b =
      if versteigerungWoertlich a b = versteigerungWederNoch a b then Wertung.ofBool (versteigerungWoertlich a b) else .offen := by
  cases a <;> cases b <;> decide

/-- Die Lesarten gehen genau dann auseinander, wenn genau einer der beiden Gründe vorliegt. -/
theorem ktnjg_lesarten_verschieden (a b : Bool) : versteigerungWoertlich a b ≠ versteigerungWederNoch a b ↔ a ≠ b := by
  cases a <;> cases b <;> decide

/-- § 33 Abs 7: Wird gegen die Genehmigung Beschwerde erhoben, bleibt der Pächter bis zur rechtskräftigen Entscheidung
    einstweiliger Pächter.
    @key 20000013/p33/abs7 -/
def istEinstweiligerPaechter (beschwerdeErhoben rechtskraeftigEntschieden : Bool) : Bool :=
  beschwerdeErhoben && !rechtskraeftigEntschieden

/-- § 33 Abs 8: Der einstweilige Pächter erlegt den Zins für seine Zeit binnen zwei Wochen nach Rechtskraft des Bescheids, der
    die Genehmigung verweigert.
    @key 20000013/p33/abs8 -/
def einstweiligerZinsRechtzeitig (rechtskraft erlag : Datum) : Wertung :=
  leistungRechtzeitig (Datum.plusTage rechtskraft 14) erlag

/-- Zwei Drittel genau genügen, auch bei der Mehrheit gegen die freie Hand; ein Zustimmender weniger reicht nicht. -/
theorem zwei_drittel_genuegen :
    eigentuemerZustimmung ⟨3, 2, 300, 200⟩ = some true ∧ eigentuemerZustimmung ⟨3, 1, 300, 200⟩ = some false ∧
    eigentuemerZustimmung ⟨3, 2, 300, 199⟩ = some false ∧ gegenFreieHandBeschlossen true 2 3 = some true ∧
    gegenFreieHandBeschlossen true 9 14 = some false := by decide

/-- Viele kleine Eigentümer allein genügen nicht: Es braucht Köpfe **und** Fläche. -/
theorem koepfe_und_flaeche (s : Eigentuemerstand) (h : eigentuemerZustimmung s = some true) :
    2 * s.eigentuemer ≤ 3 * s.zustimmende ∧ 2 * s.flaeche ≤ 3 * s.flaecheZustimmende := by
  unfold eigentuemerZustimmung at h
  split at h
  · simp at h
  · simpa using h

/-! ## Jagdverwalter (§ 34) -/

/-- § 34 Abs 1: Ist ein Jagdverwalter zu bestellen? Wenn eine Verpachtung nicht erzielt wird, oder wenn der Vertrag vorzeitig
    endet und weniger als zwölf Monate der Pachtdauer bleiben.
    @key 20000013/p34/abs1 -/
def jagdverwalterZuBestellen (nichtVerpachtbar vorzeitigBeendet : Bool) (ende_ pachtende : Datum) : Bool :=
  nichtVerpachtbar || (vorzeitigBeendet && !Pacht.restVerpachtbar (Datum.folgetag ende_) pachtende)

/-- § 34 Abs 1 Satz 2: Maßnahmen zur Verpachtung sind binnen drei Monaten nach der Bestellung einzuleiten.
    @key 20000013/p34/abs1 -/
def massnahmenRechtzeitig (bestellung einleitung : Datum) : Wertung :=
  if Datum.lt bestellung ⟨2018, 3, 1⟩ then .offen else
  behoerdenfrist bestellung (Datum.plusMonate bestellung 3) einleitung

/-- § 34 Abs 2 und 3: Die Behörde bestätigt, wenn die Person zur Pachtung einer Gemeindejagd nach § 18 zugelassen ist und nach
    ihrer bisherigen Betätigung die Gewähr bietet. Die Regeln gelten sinngemäß für den Jagdverwalter nach § 22 (Abs 5).
    @key 20000013/p34/abs2
    @key 20000013/p34/abs3
    @key 20000013/p34/abs5 -/
def verwalterZuBestaetigen (tag : Datum) (b : Bewerber) (gewaehr : Wertung) : Option Wertung :=
  (geeignet tag true b).map (fun w => Wertung.und w gewaehr)

/-! ## Jahresrechnung (§ 35) -/

/-- § 35 Abs 4: Höchstbetrag der verfallenden Anteile in Cent. Vom 23. Jänner 2021 bis 17. März 2025 waren es 5 Euro, seit
    18. März 2025 sind es 10 Euro. Davor `none`.
    @key 20000013/p35/abs4 -/
def verfallsgrenze (tag : Datum) : Option Nat :=
  if Datum.lt tag ⟨2021, 1, 23⟩ then none
  else if Datum.lt tag inkrafttreten2025 then some 500 else some 1000

/-- § 35 Abs 2: Verteilbarer Betrag in Hundertstelcent: Pachtzins und sonstige Erträge abzüglich 5 % des Pachtzinses (nicht der
    sonstigen Erträge).
    @key 20000013/p35/abs2 -/
def verteilbarMalHundert (zins sonstige : Nat) : Nat := (zins + sonstige) * 100 - zins * 5

/-- § 35 Abs 2: Anteil eines Eigentümers an der jagdlich nutzbaren, nicht ruhenden Fläche, als Bruch in Cent (Zähler, Nenner).
    `none` bei unmöglichen Flächen. Gerundet wird nicht, weil das Gesetz dazu nichts sagt.
    @key 20000013/p35/abs2 -/
def anteil (zins sonstige flaeche gesamt : Nat) : Option (Nat × Nat) :=
  if gesamt = 0 ∨ gesamt < flaeche then none
  else some (verteilbarMalHundert zins sonstige * flaeche, 100 * gesamt)

/-- § 35 Abs 4: Verfällt der Anteil zugunsten der Gemeinde? Ja, wenn er die Grenze nicht übersteigt. Geprüft mit und ohne
    sonstige Erträge (‚Anteile am Pachtzins‘); gehen die Ergebnisse auseinander, `none`.
    @key 20000013/p35/abs4 -/
def verfaellt (tag : Datum) (zins sonstige flaeche gesamt : Nat) : Option Bool :=
  match verfallsgrenze tag, anteil zins sonstige flaeche gesamt, anteil zins 0 flaeche gesamt with
  | some g, some (z, n), some (p, m) =>
    if decide (z ≤ g * n) = decide (p ≤ g * m) then some (decide (z ≤ g * n)) else none
  | _, _, _ => none

/-- Wer bei gleichem Ertrag weniger Fläche hat, dessen Anteil verfällt, wenn schon der größere verfällt. -/
theorem kleinerer_anteil_verfaellt (tag : Datum) (zins sonstige f g gesamt : Nat) (hf : f ≤ g) (hg : g ≤ gesamt)
    (h : verfaellt tag zins sonstige g gesamt = some true) : verfaellt tag zins sonstige f gesamt = some true := by
  unfold verfaellt anteil at *
  cases hv : verfallsgrenze tag with
  | none => simp [hv] at h
  | some s =>
    by_cases h0 : gesamt = 0
    · simp [hv, h0] at h
    · have h1 : ¬ gesamt < g := by omega
      have h2 : ¬ gesamt < f := by omega
      simp [hv, h0, h1] at h
      simp [h0, h2]
      have ha := Nat.le_trans (Nat.mul_le_mul_left (verteilbarMalHundert zins sonstige) hf) h.2
      have hb := Nat.le_trans (Nat.mul_le_mul_left (verteilbarMalHundert zins 0) hf) (h.1.mp h.2)
      exact ⟨iff_of_true ha hb, ha⟩

/-- § 35 Abs 1 und 3 Satz 1: Die Abrechnung ist binnen zwei Monaten nach Abschluss des Jagdjahres `jahr` (31. Dezember)
    aufzulegen.
    @key 20000013/p35/abs1
    @key 20000013/p35/abs3 -/
def abrechnungRechtzeitig (jahr : Nat) (auflage : Datum) : Wertung :=
  behoerdenfrist ⟨jahr, 12, 31⟩ (Datum.plusMonate ⟨jahr, 12, 31⟩ 2) auflage

/-- § 35 Abs 3: Die Abrechnung liegt zwei Wochen auf; Beschwerden sind binnen zwei Wochen ab der Kundmachung einzubringen.
    @key 20000013/p35/abs3 -/
def beschwerdeRechtzeitig (kundmachung eingang : Datum) (aufgabePost : Option Datum := none) : Wertung :=
  let ende := Datum.plusTage kundmachung 14
  postlauf (antragsfrist kundmachung ende eingang) (aufgabePost.map (antragsfrist kundmachung ende))

/-- § 35 Abs 5: Beträge zur Deckung eines Abgangs sind binnen zwei Wochen ab der Mitteilung einzuzahlen.
    @key 20000013/p35/abs5 -/
def abgangRechtzeitig (mitteilung zahlung : Datum) : Wertung :=
  leistungRechtzeitig (Datum.plusTage mitteilung 14) zahlung

/-- § 35 Abs 6 Satz 1: Wenn die Jagd nicht verpachtet ist, kann der Gemeinderat einen Beitrag zu den Aufwendungen einheben. Für
    die verpachtete Jagd sagt der Absatz nichts.
    @key 20000013/p35/abs6/satz1 -/
def beitragZulaessig (verpachtet : Bool) : Wertung := if verpachtet then .offen else .ja

/-- § 35 Abs 6 Satz 2 mit Abs 2: Anteil eines Eigentümers am Beitrag nach dem Flächenausmaß, als Bruch in Cent (Zähler, Nenner);
    ruhende und jagdlich nicht nutzbare Flächen zählen nicht. `none` bei unmöglichen Flächen.
    @key 20000013/p35/abs6/satz2 -/
def beitragsAnteil (aufwendungen flaeche gesamt : Nat) : Option (Nat × Nat) :=
  if gesamt = 0 ∨ gesamt < flaeche then none else some (aufwendungen * flaeche, gesamt)

/-- § 35 Abs 6 Satz 2: Die Leistungsfrist von zwei Wochen, gerechnet ab der Vorschreibung (Lesart).
    @key 20000013/p35/abs6/satz2 -/
def beitragRechtzeitig (vorschreibung zahlung : Datum) : Wertung :=
  leistungRechtzeitig (Datum.plusTage vorschreibung 14) zahlung

example : beitragsAnteil 100000 1 100 = some (100000, 100) ∧ beitragsAnteil 100000 1 0 = none ∧
    beitragsAnteil 100000 2 1 = none ∧ beitragsAnteil 100000 1 1 = some (100000, 1) := by decide
example : beitragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧ beitragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein := by
  decide +kernel

/-! ## Beispiele -/

example : versteigerungErlaubt false false false = false ∧ versteigerungErlaubt false false true = true := by decide
example : fehlende pflichtangaben = [] ∧ fehlende [.jagdgebiet, .vadium] ≠ [] ∧
    fehlende (pflichtangaben.filter (· != .kaution)) = [.kaution] := by decide
example : bedingungenGenehmigtDurchFristablauf ⟨2027, 3, 1⟩ none ⟨2027, 4, 12⟩ = .nein ∧
    bedingungenGenehmigtDurchFristablauf ⟨2027, 3, 1⟩ none ⟨2027, 4, 13⟩ = .ja ∧
    bedingungenGenehmigtDurchFristablauf ⟨2027, 3, 1⟩ (some ⟨2027, 4, 1⟩) ⟨2027, 6, 1⟩ = .nein ∧
    bedingungenGenehmigtDurchFristablauf ⟨2027, 3, 1⟩ (some ⟨2027, 5, 1⟩) ⟨2027, 6, 1⟩ = .ja := by decide +kernel
example : liegtAuf ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ ⟨2027, 4, 20⟩ = true ∧ liegtAuf ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ ⟨2027, 4, 21⟩ = false := by
  decide
/- Versteigerung am Dienstag, 15. Juni 2027: 42 Tage davor ist Dienstag, 4. Mai. -/
example : rechtzeitigKundgemacht ⟨2027, 6, 15⟩ ⟨2027, 5, 4⟩ = .ja ∧ rechtzeitigKundgemacht ⟨2027, 6, 15⟩ ⟨2027, 5, 5⟩ = .nein := by
  decide +kernel
/- Versteigerung am Sonntag, 13. Juni 2027: 42 Tage davor ist Sonntag, 2. Mai. -/
example : rechtzeitigKundgemacht ⟨2027, 6, 13⟩ ⟨2027, 5, 2⟩ = .offen ∧ rechtzeitigKundgemacht ⟨2027, 6, 13⟩ ⟨2027, 4, 30⟩ = .ja := by
  decide +kernel
example : kundmachungVollstaendig true true true true true true true = true ∧
    kundmachungVollstaendig true true true true false true true = false := by decide
example : vadiumZulaessig 100000 100000 = true ∧ vadiumZulaessig 100000 200000 = true ∧ vadiumZulaessig 100000 200001 = false ∧
    vadiumZulaessig 100000 99999 = false := by decide
example : bieterVoraussetzungenErfuellt true true true .ja .nein .ja = .ja ∧ bieterVoraussetzungenErfuellt true false true .ja .ja .ja = .nein ∧
    bieterVoraussetzungenErfuellt false true true .ja .ja .ja = .nein ∧ bieterVoraussetzungenErfuellt true true true .nein .ja .ja = .nein ∧
    bieterVoraussetzungenErfuellt true true false .nein .ja .ja = .ja ∧ bieterVoraussetzungenErfuellt true true false .nein .nein .ja = .nein ∧
    bieterVoraussetzungenErfuellt true true true .offen .nein .ja = .offen ∧ bieterVoraussetzungenErfuellt true true true .ja .nein .nein = .nein := by
  decide
example : zuSchliessen 5 false = true ∧ zuSchliessen 4 false = false ∧ zuSchliessen 9 true = false ∧
    ergebnislos 3 false = true ∧ ergebnislos 2 false = false := by decide
example : gleichzeitigesAnbot true false = .erster ∧ gleichzeitigesAnbot false true = .zweiter ∧
    gleichzeitigesAnbot true true = .los ∧ vorrang ⟨200, false⟩ ⟨100, true⟩ = .erster ∧
    vorrang ⟨100, true⟩ ⟨200, false⟩ = .zweiter ∧ vorrang ⟨100, false⟩ ⟨100, true⟩ = .zweiter := by decide
example : vadiumZurueck false false false false = .ja ∧ vadiumZurueck true true true false = .ja ∧
    vadiumZurueck true true true true = .offen ∧ vadiumZurueck true true false false = .offen ∧
    vadiumZurueck true false true false = .offen := by decide
example : neuerlichZuVersteigern [.nein, .nein] = some .ja ∧ neuerlichZuVersteigern [.nein, .ja] = some .nein ∧
    neuerlichZuVersteigern [.nein, .offen] = some .offen ∧ neuerlichZuVersteigern [] = none := by decide
example : zuschlagZuGenehmigen .ja .ja = .ja ∧ zuschlagZuGenehmigen .ja .nein = .nein ∧
    vorlageVollstaendig true true true false = false := by decide
example : waehrendBeschwerde true true = .einstweiligerPaechter ∧ waehrendBeschwerde false true = .jagdverwalter ∧
    waehrendBeschwerde true false = .keineBesondereRegel := by decide
example : beschlussNachErgebnisloserVersteigerung ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    beschlussNachErgebnisloserVersteigerung ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel
example : kostenErsatzRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ kostenErsatzRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel
example : kautionsEnde ⟨2026, 11, 1⟩ ⟨2027, 1, 1⟩ ⟨2036, 12, 31⟩ = some ⟨2027, 1, 15⟩ ∧
    kautionsEnde ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨2036, 12, 31⟩ = some ⟨2027, 3, 15⟩ ∧
    kautionsEnde ⟨2037, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2036, 12, 31⟩ = none := by decide +kernel
example : kautionEntspricht ⟨2027, 1, 1⟩ .sparbuch true 500000 500000 ⟨2037, 3, 31⟩ ⟨2036, 12, 31⟩ true = some true ∧
    kautionEntspricht ⟨2027, 1, 1⟩ .bankgarantie true 500000 500000 ⟨2037, 3, 30⟩ ⟨2036, 12, 31⟩ true = some false ∧
    kautionEntspricht ⟨2027, 1, 1⟩ .bargeld true 500000 500000 ⟨2037, 3, 31⟩ ⟨2036, 12, 31⟩ true = some false ∧
    kautionEntspricht ⟨2027, 1, 1⟩ .sparbuch true 499999 500000 ⟨2037, 3, 31⟩ ⟨2036, 12, 31⟩ true = some false ∧
    kautionEntspricht ⟨2025, 3, 17⟩ .sparbuch true 500000 500000 ⟨2037, 3, 31⟩ ⟨2036, 12, 31⟩ true = none ∧
    kautionEntspricht ⟨2027, 1, 1⟩ .sparbuch true 500000 500000 ⟨2037, 3, 31⟩ ⟨2036, 12, 31⟩ false = some false := by
  decide +kernel
example : behoerdeVerfuegt false false = .ja ∧ behoerdeVerfuegt true true = .nein ∧ behoerdeVerfuegt true false = .offen ∧
    behoerdeVerfuegt false true = .offen ∧ zuErgaenzen true 500000 400000 500000 = some 100000 ∧
    zuErgaenzen true 500000 500000 500000 = none ∧ zuErgaenzen false 500000 400000 500000 = none := by decide
example : ergaenzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ rueckgabeRechtzeitig ⟨2036, 12, 31⟩ ⟨2037, 1, 28⟩ true = some .ja ∧
    rueckgabeRechtzeitig ⟨2036, 12, 31⟩ ⟨2037, 1, 28⟩ false = none := by decide +kernel

/-- Vergabe an den bisherigen Pächter, angemessener Zins. `eignung` und `wohnsitzErfuellt` sind hier unabhängig gesetzt, um die
    Alternativen einzeln zu prüfen; bei einer Gemeindejagd verlangt die Eignung nach § 18 Abs 1a selbst schon den Wohnsitz. -/
def musterFreieHand : FreieHand :=
  { geordneterBetrieb := .ja, zinsUnverhaeltnismaessigNiedrig := .nein, sonstigerWiderspruch := .nein, eignung := .ja,
    bisherigerPaechter := true,
    wohnsitzErfuellt := .nein, eigentuemerZugestimmt := false, ewr := false }

example : freieHandVoraussetzungen ⟨2027, 1, 1⟩ musterFreieHand = some .ja ∧
    freieHandVoraussetzungen ⟨2027, 1, 1⟩ { musterFreieHand with zinsUnverhaeltnismaessigNiedrig := .ja } = some .nein ∧
    freieHandVoraussetzungen ⟨2027, 1, 1⟩ { musterFreieHand with bisherigerPaechter := false } = some .nein ∧
    freieHandVoraussetzungen ⟨2027, 1, 1⟩ { musterFreieHand with bisherigerPaechter := false, wohnsitzErfuellt := .ja, ewr := true }
      = some .ja ∧
    freieHandVoraussetzungen ⟨2027, 1, 1⟩ { musterFreieHand with eignung := .nein } = some .nein ∧
    freieHandVoraussetzungen ⟨2025, 3, 18⟩ musterFreieHand = some .ja ∧
    freieHandVoraussetzungen ⟨2025, 3, 17⟩ musterFreieHand = none := by decide
example : zustimmendeAusWiderspruechen true 3 1 = some 2 ∧ zustimmendeAusWiderspruechen false 3 1 = none ∧
    zustimmendeAusWiderspruechen true 3 4 = none ∧ zustimmendeAusWiderspruechen true 3 3 = some 0 ∧ eigentuemerZustimmung ⟨0, 0, 1, 0⟩ = none ∧
    eigentuemerZustimmung ⟨1, 2, 1, 1⟩ = none := by decide
example : 2 * 3 ≤ 3 * 2 ∧ 2 * 300 ≤ 3 * 200 := koepfe_und_flaeche ⟨3, 2, 300, 200⟩ (by decide)
example : zustimmungLiegtVor false false true = false ∧ zustimmungLiegtVor true false true = true ∧
    bvbGenehmigungNoetig true = false ∧ bvbGenehmigungNoetig false = true ∧ gegenFreieHandBeschlossen false 3 3 = none ∧
    gegenFreieHandBeschlossen true 0 0 = none := by decide
example : einwendungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ einwendungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    beschwerdeBefugt true .nein = .nein ∧ beschwerdeBefugt false .ja = .nein ∧ beschwerdeBefugt true .ja = .ja := by
  decide +kernel
example : versteigerungNachVersagung false false = .ja ∧ versteigerungNachVersagung true true = .nein ∧
    versteigerungNachVersagung true false = .offen ∧ istEinstweiligerPaechter true false = true ∧
    istEinstweiligerPaechter true true = false ∧ istEinstweiligerPaechter false false = false := by decide
example : einstweiligerZinsRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel
example : jagdverwalterZuBestellen true false ⟨2027, 6, 30⟩ ⟨2036, 12, 31⟩ = true ∧
    jagdverwalterZuBestellen false true ⟨2036, 6, 30⟩ ⟨2036, 12, 31⟩ = true ∧
    jagdverwalterZuBestellen false true ⟨2030, 6, 30⟩ ⟨2036, 12, 31⟩ = false := by decide +kernel
example : massnahmenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ massnahmenRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = .nein := by
  decide +kernel
example : verwalterZuBestaetigen ⟨2027, 1, 10⟩ Pacht.musterBewerber .ja = some .ja ∧
    verwalterZuBestaetigen ⟨2027, 1, 10⟩ Pacht.musterBewerber .offen = some .offen := by decide +kernel
example : verfallsgrenze ⟨2025, 3, 17⟩ = some 500 ∧ verfallsgrenze ⟨2025, 3, 18⟩ = some 1000 ∧
    verfallsgrenze ⟨2021, 1, 22⟩ = none := by decide
/- 1 000 Euro Zins, davon bleiben 950 Euro; ein Hundertstel der Fläche sind 9,50 Euro. -/
example : verfaellt ⟨2027, 1, 10⟩ 100000 0 1 100 = some true ∧ verfaellt ⟨2024, 1, 10⟩ 100000 0 1 100 = some false ∧
    verfaellt ⟨2027, 1, 10⟩ 100000 0 2 100 = some false ∧ verfaellt ⟨2027, 1, 10⟩ 100000 5000 1 100 = some true ∧
    verfaellt ⟨2027, 1, 10⟩ 100000 6000 1 100 = none ∧ verfaellt ⟨2027, 1, 10⟩ 100000 6000 2 100 = some false ∧ verfaellt ⟨2027, 1, 10⟩ 100000 0 1 0 = none := by decide
example : verfaellt ⟨2027, 1, 10⟩ 100000 0 1 100 = some true :=
  kleinerer_anteil_verfaellt _ _ _ 1 1 100 (by decide) (by decide) (by decide)
/- Der 28. Februar 2027 ist ein Sonntag. -/
example : abrechnungRechtzeitig 2026 ⟨2027, 2, 28⟩ = .ja ∧ abrechnungRechtzeitig 2026 ⟨2027, 3, 1⟩ = .offen ∧
    abrechnungRechtzeitig 2026 ⟨2027, 3, 2⟩ = .nein := by decide +kernel
example : beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ abgangRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    beitragZulaessig true = .offen ∧ beitragZulaessig false = .ja := by decide +kernel

/-- § 25 Abs 1: Jede der aufgezählten Angaben ist Pflicht. -/
theorem jede_angabe_ist_pflicht (a : Angabe) : a ∈ pflichtangaben := by cases a <;> decide

example : versteigerungErlaubt true false false = true ∧ versteigerungErlaubt false true false = true := by decide
/- Der 26. März 2027 ist Karfreitag. -/
example : leistungRechtzeitig ⟨2027, 3, 26⟩ ⟨2027, 3, 30⟩ = .offen := by decide +kernel
example : liegtAuf ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ ⟨2027, 2, 28⟩ = false := by decide
example : vorrang ⟨100, true⟩ ⟨100, false⟩ = .erster := by decide
example : vorlageVollstaendig true true true true = true ∧ vorlageVollstaendig false true true true = false ∧
    vorlageVollstaendig true false true true = false ∧ vorlageVollstaendig true true false true = false := by decide
/- Zwei Wochen ab Dienstag, 2. März 2027, enden am Dienstag, 16. März. -/
example : kostenErsatzRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧ kostenErsatzRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein ∧
    ergaenzungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧ ergaenzungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein ∧
    einstweiligerZinsRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧
    einstweiligerZinsRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein ∧
    einwendungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧ einwendungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein ∧
    beschwerdeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧ beschwerdeRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein ∧
    abgangRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧ abgangRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein := by
  decide +kernel
example : rueckgabeRechtzeitig ⟨2036, 12, 31⟩ ⟨2037, 1, 29⟩ true = some .nein := by decide +kernel
example : kautionsEnde ⟨2036, 12, 31⟩ ⟨2027, 1, 1⟩ ⟨2036, 12, 31⟩ = some ⟨2037, 1, 14⟩ ∧
    kautionEntspricht ⟨2025, 3, 18⟩ .sparbuch true 1 1 ⟨2037, 3, 31⟩ ⟨2036, 12, 31⟩ true = some true := by decide +kernel
example : eigentuemerZustimmung ⟨3, 3, 300, 300⟩ = some true ∧ gegenFreieHandBeschlossen true 3 3 = some true := by decide
example : freieHandVoraussetzungen ⟨2027, 1, 1⟩ { musterFreieHand with bisherigerPaechter := false, ewr := true } = some .nein := by
  decide
example : verwalterZuBestaetigen ⟨2027, 1, 10⟩ { Pacht.musterBewerber with wohnsitzErmoeglicht := .nein } .ja = some .nein := by
  decide +kernel
example : verfallsgrenze ⟨2021, 1, 23⟩ = some 500 := by decide

/- Postaufgabe am letzten Tag, Zugang danach: offen. Aufgabe danach: zu spät. -/
example : einwendungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 18⟩ (some ⟨2027, 3, 15⟩) = .offen ∧
    einwendungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 18⟩ (some ⟨2027, 3, 16⟩) = .nein ∧
    einwendungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ (some ⟨2027, 3, 12⟩) = .ja ∧
    beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 18⟩ (some ⟨2027, 3, 15⟩) = .offen ∧
    beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 18⟩ (some ⟨2027, 3, 16⟩) = .nein := by decide +kernel
example : postlauf .offen none = .offen ∧ postlauf .offen (some .nein) = .offen ∧ postlauf .nein (some .offen) = .offen ∧
    postlauf .ja (some .nein) = .ja := by decide

/- Vor der modellierten Fassung wird nicht gerechnet. -/
example : leistungRechtzeitig ⟨1999, 3, 1⟩ ⟨1999, 3, 1⟩ = .offen ∧ rechtzeitigKundgemacht ⟨1999, 6, 15⟩ ⟨1999, 4, 1⟩ = .offen ∧
    bedingungenGenehmigtDurchFristablauf ⟨2013, 12, 31⟩ none ⟨2027, 1, 1⟩ = .offen ∧
    kautionsEnde ⟨2025, 3, 17⟩ ⟨2027, 1, 1⟩ ⟨2036, 12, 31⟩ = none ∧
    ergaenzungRechtzeitig ⟨2025, 3, 17⟩ ⟨2025, 3, 18⟩ = .offen ∧ rueckgabeRechtzeitig ⟨2025, 3, 17⟩ ⟨2025, 3, 18⟩ true = none ∧
    einwendungRechtzeitig ⟨2025, 3, 17⟩ ⟨2025, 3, 18⟩ = .offen ∧ massnahmenRechtzeitig ⟨2018, 2, 28⟩ ⟨2018, 3, 1⟩ = .offen := by
  decide +kernel
example : ergaenzungRechtzeitig ⟨2025, 3, 18⟩ ⟨2025, 3, 19⟩ = .ja ∧ rueckgabeRechtzeitig ⟨2025, 3, 18⟩ ⟨2025, 3, 19⟩ true = some .ja ∧
    einwendungRechtzeitig ⟨2025, 3, 18⟩ ⟨2025, 3, 19⟩ = .ja ∧ massnahmenRechtzeitig ⟨2018, 3, 1⟩ ⟨2018, 3, 2⟩ = .ja ∧
    bedingungenGenehmigtDurchFristablauf ⟨2014, 1, 1⟩ none ⟨2014, 6, 1⟩ = .ja := by decide +kernel

/- Grenztage: das Jahr 2000, der erste Tag der Fassung, Genehmigung am Tag des Pachtbeginns. -/
example : leistungRechtzeitig ⟨2000, 6, 1⟩ ⟨2000, 6, 1⟩ = .ja ∧ rechtzeitigKundgemacht ⟨2000, 6, 15⟩ ⟨2000, 4, 3⟩ = .ja ∧
    kautionsEnde ⟨2025, 3, 18⟩ ⟨2025, 1, 1⟩ ⟨2036, 12, 31⟩ = some ⟨2025, 4, 1⟩ ∧
    kautionsEnde ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2036, 12, 31⟩ = some ⟨2027, 1, 15⟩ ∧
    liegtAuf ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ ⟨2027, 3, 1⟩ = true := by decide +kernel

end AustrianLawLean.KtnJG.Verwertung
