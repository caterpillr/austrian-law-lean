import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UrhG.Nutzung
import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Freie Nutzungen von Darbietungen: Privatkopie, Tagesbericht, Wissenschaft, Saalübertragung, Redner (§ 71 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 71 (`NOR40241415`).

* **Privatkopie:** Gesendete und abrufbare Darbietungen und Wiedergaben von Trägern dürfen privat aufgenommen werden; der Mitschnitt im Konzert ist nicht dabei.
* **Berichte, Wissenschaft, Unterricht, Zitat:** im gerechtfertigten Umfang, mit Quelle.
* **Veranstalter:** darf in einen anderen Raum des Hauses übertragen.

* **Geltung:** Heutige Fassung, seit 1. Jänner 2022 (§ 116 Abs 13); ältere Fälle sind nicht geprüft. Wer überhaupt geschützt ist (§§ 97 bis 99c), ist nicht gerechnet.

Zitate:
* **§ 71 Abs 1 UrhG:** „Jede natürliche Person darf eine durch Rundfunk gesendete und der Öffentlichkeit zur Verfügung gestellte Darbietung sowie die mit Hilfe eines
  Bild- oder Schallträgers bewirkte Wiedergabe einer Darbietung auf einem Bild- oder Schallträger festhalten und von diesem einzelne Vervielfältigungsstücke
  herstellen, soweit dies zum privaten Gebrauch und weder für unmittelbare noch mittelbare kommerzielle Zwecke geschieht. § 42 Abs. 2 und 3 sowie 5 bis 7, § 42a und
  § 42b Abs. 1 und 3 bis 9 gelten entsprechend.“
* **§ 71 Abs 5 UrhG:** „Für den Vortrag einer der im § 43 bezeichneten Reden durch den Redner selbst gelten die Vorschriften der §§ 66 bis 70 und 72 nicht..“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §71"` (Justiz): ein Treffer, RS0077017 (Fälligkeit eines Pauschalhonorars, hier nicht gerechnet).

## Spannungen

### Privatkopie: „gesendete und … zur Verfügung gestellte“ Darbietung
**Art:** Materialien

**Wortlaut:** § 71 Abs 1 Satz 1 UrhG: „eine durch Rundfunk gesendete und der Öffentlichkeit zur Verfügung gestellte Darbietung“. Wörtlich genommen müsste beides zutreffen.

**Materialien:** ErläutRV 687 BlgNR XXV. GP, zu § 71 (https://www.parlament.gv.at/dokument/XXV/I/687/fnameorig_423834.html): ‚Abs. 1 … entspricht dem bisherigen § 69 Abs. 2, wird jedoch um die Möglichkeit der privaten Vervielfältigung ›öffentlich zur Verfügung gestellter‹ Darbietungen … ergänzt‘.

**Modell:** `privateAufnahmeGreift` liest das „und“ als „oder“: Rundfunk und Abruf sind je eine eigene Quelle.

## Zweifel

* **Zitat (Abs 3 Satz 3):** „Dasselbe gilt“ ist als Zulässigkeit im durch das Zitat gerechtfertigten Umfang gelesen; ob auch die Quellenangabe des Satzes 2 mitgeht, ist eine Lesart, gerechnet wird sie wie im Unterricht.

## Nicht modelliert

* @nicht-modelliert 10001848/p71/abs1/satz2: Entsprechende Geltung von § 42 Abs 2, 3, 6, 7, § 42a und der Speichermedienvergütung (§ 42b); die Vergütung ist in `UrhG.Speichermedienverguetung` gerechnet, der Abs 5 des § 42 ist in der Privatkopie enthalten.
* @nicht-modelliert 10001848/p71/abs6: Liste der entsprechend geltenden freien Nutzungen (§§ 41, 41a, 42d, 42e, 42g, 42h, 56, 56a, 56e, 56f, 57 Abs 3a); die Nutzungen selbst stehen in den Modulen zu diesen Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 71 UrhG: freie Nutzungen von Darbietungen (Privatkopie, Berichterstattung, Wissenschaft, Saalübertragung) | `konzert_mitschnitt`, `bericht_und_saal`

namespace AustrianLawLean.UrhG.DarbietungenFrei

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG (allesErfuellt)

/-- Woraus aufgenommen wird. -/
inductive Quelle where
  /-- Rundfunksendung. -/
  | rundfunk
  /-- Der Öffentlichkeit zur Verfügung gestellt (abrufbar, etwa Streaming). -/
  | abrufbar
  /-- Wiedergabe von einem Bild- oder Schallträger. -/
  | wiedergabeVomTraeger
  /-- Die Darbietung selbst, live im Saal. -/
  | liveImSaal
  deriving DecidableEq, Repr

/-- § 71 Abs 1 Satz 1: Erlaubt die private Aufnahme. Natürliche Person, privat, nicht kommerziell, einzelne Stücke, aus einer der drei Quellen; § 42 Abs 5 gilt entsprechend
    (Vorlage offensichtlich rechtswidrig: keine Privatkopie). `nein` heißt nur: diese Ausnahme hilft nicht, mit Einwilligung bleibt alles möglich.
    * @key 10001848/p71/abs1/satz1 -/
def privateAufnahmeGreift (q : Quelle) (natuerlichePerson privat kommerziell einzelne : Bool) (vorlageOffensichtlichRechtswidrig : Wertung) : Wertung :=
  allesErfuellt [ofBool (q != .liveImSaal && natuerlichePerson && privat && !kommerziell && einzelne), vorlageOffensichtlichRechtswidrig.nicht]

/-- **Konzert und Radio:** Den Mitschnitt im Saal deckt die Privatkopie nicht, die Aufnahme aus dem Radio schon. -/
theorem konzert_mitschnitt :
    privateAufnahmeGreift .liveImSaal true true false true nein = nein ∧ privateAufnahmeGreift .rundfunk true true false true nein = ja ∧
    privateAufnahmeGreift .abrufbar true true false true nein = ja ∧ privateAufnahmeGreift .wiedergabeVomTraeger true true false true nein = ja ∧
    privateAufnahmeGreift .rundfunk false true false true nein = nein ∧ privateAufnahmeGreift .rundfunk true false false true nein = nein ∧
    privateAufnahmeGreift .rundfunk true true true true nein = nein ∧ privateAufnahmeGreift .rundfunk true true false false nein = nein ∧
    privateAufnahmeGreift .rundfunk true true false true ja = nein ∧ privateAufnahmeGreift .rundfunk true true false true Wertung.offen = Wertung.offen := by decide

/-- § 71 Abs 2 Satz 1: Berichterstattung über Tagesereignisse: die Darbietung wird bei dem Vorgang öffentlich wahrnehmbar und der Umfang ist durch den Informationszweck gerechtfertigt.
    * @key 10001848/p71/abs2/satz1 -/
def berichtGreift (berichtUeberTagesereignis beimVorgangWahrnehmbar umfangGerechtfertigt : Wertung) : Wertung :=
  allesErfuellt [berichtUeberTagesereignis, beimVorgangWahrnehmbar, umfangGerechtfertigt]

/-- § 71 Abs 2 Satz 2: Ist die Quelle anzugeben? Ausgenommen Unmöglichkeit und bloß beiläufige Einbeziehung.
    * @key 10001848/p71/abs2/satz2 -/
def quelleImBerichtAnzugeben (unmoeglich beilaeufig : Wertung) : Wertung := (oder unmoeglich beilaeufig).nicht

/-- § 71 Abs 3 Satz 1: Einzelne Darbietungen zu Wissenschaft oder Unterricht, im durch den nicht kommerziellen Zweck gerechtfertigten Umfang.
    * @key 10001848/p71/abs3/satz1 -/
def wissenschaftUnterrichtGreift (einzelne wissenschaftOderUnterricht nichtKommerziellGerechtfertigt : Wertung) : Wertung :=
  allesErfuellt [einzelne, wissenschaftOderUnterricht, nichtKommerziellGerechtfertigt]

/-- § 71 Abs 3 Satz 3: Zitat einer Darbietung. Einzelne Darbietungen, Zitatzweck, Umfang durch den Zweck gerechtfertigt.
    * @key 10001848/p71/abs3/satz3 -/
def zitatDarbietungGreift (einzelne zitatzweck umfangGerechtfertigt : Wertung) : Wertung := allesErfuellt [einzelne, zitatzweck, umfangGerechtfertigt]

/-- § 71 Abs 3 Satz 2: Quelle ist bei Wissenschaft, Unterricht (und Zitat) anzugeben, außer es ist unmöglich.
    * @key 10001848/p71/abs3/satz2 -/
def quelleBeiWissenschaftAnzugeben (unmoeglich : Wertung) : Wertung := unmoeglich.nicht

/-- § 71 Abs 4: Der Veranstalter darf aufnehmen und im Veranstaltungsgebäude wiedergeben, um die Veranstaltung in einem anderen Raum wahrnehmbar zu machen.
    * @key 10001848/p71/abs4 -/
def saalUebertragungGreift (istVeranstalter imSelbenGebaeude zumZweckAndererRaum : Wertung) : Wertung :=
  allesErfuellt [istVeranstalter, imSelbenGebaeude, zumZweckAndererRaum]

/-- § 71 Abs 5: Gelten §§ 66 bis 70 und 72 für diesen Vortrag? Nicht, wenn der Redner selbst eine Rede nach § 43 vorträgt.
    * @key 10001848/p71/abs5 -/
def darbietungsschutzGreift (redeNach43 vortragDurchRednerSelbst : Wertung) : Wertung := (und redeNach43 vortragDurchRednerSelbst).nicht

/-- **Bericht, Zitat, Nebenraum:** Alles braucht seine Voraussetzungen; die eigene Rede des Redners ist keine geschützte Darbietung. -/
theorem bericht_und_saal :
    berichtGreift ja ja ja = ja ∧ berichtGreift ja nein ja = nein ∧ berichtGreift ja ja Wertung.offen = Wertung.offen ∧ berichtGreift nein ja ja = nein ∧
    quelleImBerichtAnzugeben nein nein = ja ∧ quelleImBerichtAnzugeben ja nein = nein ∧ quelleImBerichtAnzugeben nein ja = nein ∧
    wissenschaftUnterrichtGreift ja ja ja = ja ∧ wissenschaftUnterrichtGreift ja ja nein = nein ∧ wissenschaftUnterrichtGreift nein ja ja = nein ∧ zitatDarbietungGreift ja ja ja = ja ∧ zitatDarbietungGreift ja nein ja = nein ∧ zitatDarbietungGreift nein ja ja = nein ∧ zitatDarbietungGreift ja ja nein = nein ∧
    quelleBeiWissenschaftAnzugeben nein = ja ∧ quelleBeiWissenschaftAnzugeben ja = nein ∧
    saalUebertragungGreift ja ja ja = ja ∧ saalUebertragungGreift ja nein ja = nein ∧ saalUebertragungGreift nein ja ja = nein ∧ saalUebertragungGreift ja ja nein = nein ∧ darbietungsschutzGreift ja ja = nein ∧ darbietungsschutzGreift ja nein = ja ∧ darbietungsschutzGreift nein ja = ja := by decide

end AustrianLawLean.UrhG.DarbietungenFrei
