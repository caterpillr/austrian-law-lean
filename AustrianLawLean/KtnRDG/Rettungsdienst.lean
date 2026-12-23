import AustrianLawLean.Grundlagen.Datum
/-!
# Kärntner Rettungsdienstgesetz (K-RDG): Verlässlichkeit der Vertreter, Rettungsbeitrag, Kostenanteil, Strafrahmen (§ 5, § 9, § 9a, § 9b, § 12 K-RDG)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 22. Dezember 2026 (abgefragt am 22. Dezember 2026), CC BY 4.0.
Kärntner Rettungsdienstgesetz – K-RDG, LGBl. Nr. 96/1992, zuletzt geändert durch LGBl. Nr. 63/2024 (Gesetzesnummer `10000150`).
Dokumentnummern (Landesnummern, NOR): § 5 `LKT40010106`, § 9 `LKT40019796`, § 9a `LKT40019797`, § 9b `LKT40019795`, § 12 `LKT12002250`.

**Geltung:** Die Antworten gelten für Sachverhalte ab dem 7. August 2024; davor nicht erfasst. §§ 9 und 9a in der verwendeten Fassung
(LGBl. Nr. 63/2024, kundgemacht am 6. August 2024) gelten ab diesem Tag, § 9b ab dem 1. Juli 2024; § 5 und § 12 sind älter.

Zitate:
* **§ 5 Abs 2 lit c K-RDG (Auszug):** „[…] gegen die Verläßlichkeit ihrer Vertreter keine Bedenken bestehen; Verläßlichkeit ist
  jedenfalls dann ausgeschlossen, wenn eine satzungsgemäß zur Vertretung der Rettungsorganisation berufene Person - besteht in Kärnten
  nur eine Einsatzzentrale, nicht aber der Sitz der juristischen Person, auch die gemäß Abs. 2a namhaft zu machende Person - durch ein inländisches
  Gericht wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer mehr als einjährigen Freiheitsstrafe verurteilt
  wurde […]“
* **§ 9 Abs 1 K-RDG:** „Die Gemeinde hat für die Besorgung von Aufgaben des Hilfs- und Rettungsdienstes als Rettungsbeitrag je Einwohner
  einen jährlichen Beitrag an das Land zu entrichten, der sich wie folgt zusammensetzt: a) Vorhaltungsbeitrag: 3,60 Euro b)
  Verteilungsbeitrag: 7,86 Euro“
* **§ 9 Abs 4 K-RDG (Einleitung):** „Der Vorhaltungsbeitrag und der Verteilungsbeitrag gemäß § 9 Abs. 1 sind jährlich durch Verordnung der
  Landesregierung nach folgenden Vorgaben zu valorisieren […]“
* **§ 9 Abs 5 Z 2 K-RDG:** „Die Summe der Verteilungsbeiträge wird wie folgt aufgeteilt: a) zu 87 v.H. an die anerkannten
  Rettungsorganisationen aus dem Bereich des allgemeinen Hilfs- und Rettungsdienstes; b) zu 13 v.H. an die anerkannten Rettungsorganisationen
  der besonderen Hilfs- und Rettungsdienste (§ 4), und zwar davon 59,5 v.H. für Bergrettungsdienste, 38,5 v.H. für Wasserrettungsdienste und
  jeweils 1 v.H. für Höhlenrettungsdienste sowie die Rettungshundebrigade.“
* **§ 9a Abs 1 K-RDG:** „Die Kosten für die notärztliche Versorgung mittels bodengebundenem Notarztdienst sind vom Land zu tragen. Die
  Gemeinden haben den Kostenaufwand für Leistungen nach § 4b in Höhe von 50 vH zu erstatten.“
* **§ 9b Abs 1 K-RDG:** „Die Kosten für Leistungen nach § 4a (Flugrettungsdienst) sind vom Land zu tragen. Die Gemeinden haben den
  Kostenaufwand in Höhe von 50 vH zu erstatten.“
* **§ 12 Abs 2 K-RDG:** „Verwaltungsübertretungen sind von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2180 Euro zu bestrafen.
  Ersatzfreiheitsstrafen sind nicht vorgesehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Nicht gelesen und nicht zitiert: die Kärntner
Rettungsbeitrags-Verordnung 2026 (K-RBV 2026, LGBl. Nr. 37/2026, Gesetzesnummer `20001045`), die den Rettungsbeitrag für 2026 festsetzt (das
RIS führt im konsolidierten Text nur Titel und Datum, die Beträge sind daher hier nicht angegeben),
und die Verordnungen zur Anerkennung; die Materialien.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 im RIS mit den Normen ‚RettungsdienstG Krnt‘ und ‚K-RDG‘ sowie dem Wort ‚Rettungsdienstgesetz‘
(Justiz, Vfgh, Vwgh, Lvwg): keine Treffer zum Kärntner Gesetz. Kein Rechtssatz in diesem Modul.

## Befunde

Die Sätze folgen großteils unmittelbar aus den Definitionen (ausgewiesen): Sie halten die Modellregel an ihren Grenzen fest und sind
keine Entdeckung.

* **Die Regel nennt einen hinreichenden Ausschlussgrund (`ktnrdg_verlaesslichkeit_grenze`):** Eine Verurteilung durch ein inländisches Gericht zu
  mehr als zwölf Monaten Freiheitsstrafe, mit Vorsatz, gegen eine vertretungsberechtigte Person (oder den Bereichsbeauftragten nach Abs 2a) schließt die Verlässlichkeit jedenfalls aus;
  zwölf Monate erfüllen die Regel nicht, dreizehn schon (`ktnrdg_verlaesslichkeit_grenze`). Ob die Verlässlichkeit ohne diesen Grund gegeben ist,
  sagt der Wortlaut nicht; das Modell lässt das offen. „Mehr als einjährig“ ist als mehr als zwölf Monate gezählt (Lesart; Tage werden nicht
  umgerechnet).
* **Mehrere kurze Verurteilungen addieren sich nicht (`zwei_kurze_nicht_ausgeschlossen`):** Die Regel fragt nach einer Verurteilung
  zu mehr als einem Jahr. Dass zwei Verurteilungen zu je sieben Monaten zusammen mehr ergeben, sagt der Text nicht; das Modell rechnet
  sie nicht zusammen (Lesart, die der Wortlaut „einer oder mehrerer … zu einer … verurteilt“ nahelegt, aber nicht ausspricht).
* **Der Rettungsbeitrag besteht aus zwei Stammbeträgen (`stammbetrag_summe`):** Vorhaltungsbeitrag 3,60 Euro und Verteilungsbeitrag
  7,86 Euro, zusammen 11,46 Euro je Einwohner. Diese Stammbeträge sind der Wortlaut; die jährlich gültigen Beträge folgen der Valorisierung
  nach § 9 Abs 4 und stehen nicht im Gesetz. Das Modell führt die Stammbeträge als Konstanten des Wortlauts; die valorisierten Beträge sind
  nicht gemodelt.
* **Die Verteilung des Verteilungsbeitrags ist vollständig aufgeteilt (`ktnrdg_verteilung_summe`, `besondere_summe`):** 87 und 13 v.H. ergeben
  100; die besonderen Dienste erhalten 59,5, 38,5, 1 und 1 v.H., also ebenfalls 100 v.H. des eigenen Anteils. Das gilt im Modell in
  Promille, damit alles ganzzahlig bleibt.
* **Die Gemeinden tragen zusammen die Hälfte der Kosten, das Land den Rest (`gemeindeanteil_nicht_mehr_als_land`):** Für geraden
  Cent-Betrag ist der Gemeindeanteil genau die Hälfte (`gemeindeanteil_gerade`); den Anteil einzelner Gemeinden bestimmt die gewichtete
  Volkszahl, nicht modelliert. Bei ungeradem Betrag ist die Rundung nicht geregelt (Lesart).
* **Die Geldstrafe ist nur nach oben begrenzt (`geldstrafe_hoechstens`):** „bis zu 2180 Euro“ ist eine Grenze, keine feste
  Strafe. Eine Untergrenze nennt die Vorschrift nicht; das allgemeine Mindestmaß des Verwaltungsstrafrechts ist nicht modelliert.
  Ersatzfreiheitsstrafen sind nach § 12 Abs 2 nicht vorgesehen.
## Nicht modelliert

* **§§ 1 bis 3 (Zielsetzung, Anwendungsbereich, Aufgaben) und § 5a (Anerkennung einer Flugrettungsorganisation).**
* Die Tilgung: lit c nennt sie nicht; die Folgen einer Tilgung nach dem Tilgungsgesetz sind nicht geprüft.
* **§ 5 Abs 1 bis 2a, 3 bis 12 (Anerkennung, Rettungskonkurrenz, Flugrettungs- und Bereichsbeauftragter, Anerkennungen per Gesetz):** Nur der
  Ausschluss durch die Verurteilung nach Abs 2 lit c ist modelliert. Die Bedenken nach lit c im Übrigen sind eine Wertung und bleiben offen.
* **§ 4, § 4a, § 4b, § 4c (Aufgaben, Flugrettung, Notarzt, Leitstelle):** Aufgabenbeschreibung ohne eigene Zahl oder Frist.
* **§ 6, § 7 (Pflichten und Entschädigung für Schäden bei Einsätzen):** Der Anspruch hängt an Schadenersatzansprüchen gegen Dritte und an
  einer Wertung („angemessen“); nicht modelliert.
* **§ 9 Abs 2 bis 4 (Vorschüsse, Valorisierung nach Verbraucherpreisindex und Kollektivvertrag):** Die Valorisierung ist Verordnung; siehe oben.
* **§ 9 Abs 5 Z 1 (Vorhaltungsbeitrag für den 24-Stunden-Dienst) und Abs 7 (Aufteilung nach gefahrenen Kilometern, Personen und Einsätzen):**
  Die Aufteilung innerhalb des allgemeinen Dienstes ist eine Wertung nach drei Parametern; nicht modelliert.
* **§ 9a Abs 2 bis 5 und § 9b Abs 2 bis 5 (gewichtete Volkszahl, Finanzkraftfaktor, Vorschüsse):** Die Aufteilung auf die Gemeinden ist
  eine Rechenregel mit Bezug auf das FAG 2024; nicht modelliert. Nur der 50-Prozent-Satz ist gemodelt.
* **§ 10 (Aufsicht, Rechnungslegung bis 30. Juni):** Nur Organisationspflichten; keine Rechtsfolge im Modell.
* **§ 11 (Zurechnung als Hilfsorgan der Gemeinde) und § 8 (Verständigungspflicht):** Keine Zahl oder Frist.
* **§ 12 Abs 1 (Tatbestände) und Abs 3 (Zufluss an die Gemeinde):** Die Tatbestände sind nicht als Rechenregel modelliert; ob ein
  Verhalten „mutwillig“ oder „mißbräuchlich“ ist, ist eine Wertung.
* **Anlage 1 (Übergangsrecht 2008, 2012, 2015, 2019, 2022):** Die Inkrafttretens- und Übergangsbestimmungen sind abgelaufen; nicht modelliert.
-/
-- Modultabelle: §§ 5, 9, 9a, 9b, 12 K-RDG | `verlaesslichkeitJedenfallsAusgeschlossen`, `ktnrdg_verteilung_summe`, `gemeindeanteilCent`, `geldstrafeHoechstens`

namespace AustrianLawLean.KtnRDG.Rettungsdienst

open AustrianLawLean.Grundlagen

/-- Ab diesem Tag gelten §§ 9 und 9a in der verwendeten Fassung LGBl. Nr. 63/2024 (kundgemacht am 6. August 2024). -/
def geltungsbeginn : Datum := ⟨2024, 8, 7⟩

/-- Die einzige Stelle, an der der Geltungsbeginn wirkt: Für einen Sachverhalt vor `geltungsbeginn` gibt es keine Antwort. -/
def geltend {α : Type} (tag : Datum) (antwort : α) : Option α :=
  if Datum.le geltungsbeginn tag then some antwort else none


/-- Eine gerichtliche Verurteilung (§ 5 Abs 2 lit c K-RDG). Die Felder sind Tatsachen ohne Voreinstellung: Vorsatz, Dauer der
Freiheitsstrafe in Monaten (Lesart: ‚mehr als einjährig‘ = mehr als zwölf Monate), Verurteilung durch ein inländisches Gericht und
Vertretungsberechtigung nach den Satzungen. -/
structure Verurteilung where
  vorsatz : Bool
  freiheitsstrafeMonate : Nat
  inlaendischesGericht : Bool
  vertretungsberechtigt : Bool
  /-- Bereichsbeauftragter nach Abs 2a, wenn in Kärnten nur eine Einsatzzentrale, nicht aber der Sitz besteht (Tatsache). -/
  bereichsbeauftragter : Bool

/-- Beispiel: eine Verurteilung durch ein inländisches Gericht einer vertretungsberechtigten Person. -/
def beispielVerurteilung (vorsatz : Bool) (monate : Nat) : Verurteilung :=
  { vorsatz := vorsatz, freiheitsstrafeMonate := monate, inlaendischesGericht := true, vertretungsberechtigt := true,
    bereichsbeauftragter := false }

/-- § 5 Abs 2 lit c K-RDG: „Verläßlichkeit ist jedenfalls dann ausgeschlossen, wenn […] durch ein inländisches Gericht wegen einer oder
mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer mehr als einjährigen Freiheitsstrafe verurteilt wurde […]“.
Die Regel nennt einen hinreichenden Grund: Sie sagt, wann die Verlässlichkeit jedenfalls ausgeschlossen ist, nicht, wann sie gegeben
ist; ist sie nicht erfüllt, bleibt die Verlässlichkeit nach dem Wortlaut offen (Wertung, nicht modelliert). Jede einzelne Verurteilung wird
für sich betrachtet; mehrere werden nicht zusammengerechnet (Lesart). -/
def verlaesslichkeitJedenfallsAusgeschlossen (tag : Datum) (vs : List Verurteilung) : Option Bool :=
  geltend tag
    (vs.any (fun v => (v.vertretungsberechtigt || v.bereichsbeauftragter) && v.inlaendischesGericht && v.vorsatz && 12 < v.freiheitsstrafeMonate))

/-- Grenze: zwölf Monate mit Vorsatz erfüllen die Regel nicht, dreizehn schon. -/
theorem ktnrdg_verlaesslichkeit_grenze :
    verlaesslichkeitJedenfallsAusgeschlossen ⟨2026, 6, 1⟩ [beispielVerurteilung true 12] = some false ∧
      verlaesslichkeitJedenfallsAusgeschlossen ⟨2026, 6, 1⟩ [beispielVerurteilung true 13] = some true := by decide

/-- Geltungsbeginn, beide Seiten. -/
theorem ktnrdg_geltungsbeginn_grenze :
    verlaesslichkeitJedenfallsAusgeschlossen ⟨2024, 8, 6⟩ [beispielVerurteilung true 13] = none ∧
      verlaesslichkeitJedenfallsAusgeschlossen ⟨2024, 8, 7⟩ [beispielVerurteilung true 13] = some true := by decide

/-- Ohne Vorsatz greift die Regel nicht (sie verlangt Vorsatz). -/
theorem fahrlaessig_nicht_jedenfalls_ausgeschlossen :
    verlaesslichkeitJedenfallsAusgeschlossen ⟨2026, 6, 1⟩ [beispielVerurteilung false 24] = some false := by decide

/-- Zwei Verurteilungen zu je sieben Monaten erfüllen die Regel nach dem Modell nicht (keine Zusammenrechnung, Lesart). -/
theorem zwei_kurze_nicht_ausgeschlossen :
    verlaesslichkeitJedenfallsAusgeschlossen ⟨2026, 6, 1⟩ [beispielVerurteilung true 7, beispielVerurteilung true 7] = some false := by decide

/-- Satz: Ab dem Geltungsbeginn gilt der Ausschluss, sobald eine einzelne Verurteilung die Bedingung erfüllt, egal wo sie in der Liste
steht. -/
theorem ausschluss_durch_eine_verurteilung (tag : Datum) (hg : Datum.le geltungsbeginn tag = true) (vs : List Verurteilung)
    (v : Verurteilung) (hmem : v ∈ vs) (hv : v.vertretungsberechtigt = true) (hi : v.inlaendischesGericht = true)
    (h : v.vorsatz = true) (hm : 12 < v.freiheitsstrafeMonate) :
    verlaesslichkeitJedenfallsAusgeschlossen tag vs = some true := by
  unfold verlaesslichkeitJedenfallsAusgeschlossen geltend
  have : vs.any (fun v => (v.vertretungsberechtigt || v.bereichsbeauftragter) && v.inlaendischesGericht && v.vorsatz &&
      12 < v.freiheitsstrafeMonate) = true := List.any_eq_true.mpr ⟨v, hmem, by simp [hv, hi, h, hm]⟩
  simp [hg, this]

example : verlaesslichkeitJedenfallsAusgeschlossen ⟨2026, 6, 1⟩ [beispielVerurteilung false 3, beispielVerurteilung true 13] = some true :=
  ausschluss_durch_eine_verurteilung _ (by decide) _ (beispielVerurteilung true 13) (List.mem_cons_of_mem _ (List.mem_cons_self ..))
    rfl rfl rfl (by decide)

/-- Der Bereichsbeauftragte zählt auch ohne Vertretungsberechtigung; wer weder das eine noch das andere ist, zählt nicht. -/
example : verlaesslichkeitJedenfallsAusgeschlossen ⟨2026, 6, 1⟩
      [{ beispielVerurteilung true 13 with vertretungsberechtigt := false, bereichsbeauftragter := true }] = some true ∧
    verlaesslichkeitJedenfallsAusgeschlossen ⟨2026, 6, 1⟩ [{ beispielVerurteilung true 13 with vertretungsberechtigt := false }]
      = some false := by
  decide

/-- Nicht-Leerheit: eine Verurteilung durch ein ausländisches Gericht schließt nach der Regel nicht aus (der Text verlangt ein
inländisches Gericht). -/
theorem auslaendisches_gericht_nicht_ausgeschlossen :
    verlaesslichkeitJedenfallsAusgeschlossen ⟨2026, 6, 1⟩ [{ beispielVerurteilung true 24 with inlaendischesGericht := false }]
      = some false := by decide

/-- § 9 Abs 1 K-RDG: Stammbetrag je Einwohner in Cent, Vorhaltungsbeitrag 3,60 Euro (360 Cent) und Verteilungsbeitrag 7,86 Euro (786 Cent).
Die jährlich gültigen Beträge nach § 9 Abs 4 stehen in einer Verordnung und sind nicht gemodelt. -/
def vorhaltungsbeitragCent : Nat := 360

def verteilungsbeitragCent : Nat := 786

/-- Rettungsbeitrag je Einwohner nach dem Wortlaut des § 9 Abs 1 K-RDG (Summe der beiden Stammbeträge, in Cent). -/
def stammbetragJeEinwohner (tag : Datum) : Option Nat := geltend tag (vorhaltungsbeitragCent + verteilungsbeitragCent)

/-- Satz: Die beiden Stammbeträge ergeben 11,46 Euro je Einwohner (1 146 Cent). Ausgewiesen: Summe von Konstanten. -/
theorem stammbetrag_summe : stammbetragJeEinwohner ⟨2026, 6, 1⟩ = some 1146 := by decide

/-- § 9 Abs 5 Z 2 K-RDG: Verteilung des Verteilungsbeitrags, in Promille des Verteilungsbeitrags. Allgemeiner Dienst 87 v.H. (870 ‰),
besondere Dienste 13 v.H. (130 ‰). -/
def anteilAllgemein : Nat := 870

def anteilBesondere : Nat := 130

/-- Satz: Der Verteilungsbeitrag wird vollständig aufgeteilt, 870 und 130 ‰ ergeben 1 000 ‰. -/
theorem ktnrdg_verteilung_summe : anteilAllgemein + anteilBesondere = 1000 := by decide

/-- § 9 Abs 5 Z 2 lit b K-RDG: die besonderen Dienste teilen ihre 13 v.H. auf: Berg 59,5 v.H. (595 ‰ des Anteils), Wasser 38,5 v.H.
(385 ‰), Höhle 1 v.H. (10 ‰) und Rettungshundebrigade 1 v.H. (10 ‰). -/
def besondereAufteilung : List Nat := [595, 385, 10, 10]

/-- Satz: Die Aufteilung der besonderen Dienste ergibt 1 000 ‰ ihres Anteils. -/
theorem besondere_summe : besondereAufteilung.foldl (· + ·) 0 = 1000 := by decide

/-- § 9a Abs 1 und § 9b Abs 1 K-RDG: Die Gemeinden erstatten zusammen 50 v.H. der Kosten (in Cent); den Anteil jeder einzelnen Gemeinde
bestimmt die gewichtete Volkszahl (§ 9a Abs 2, nicht modelliert). Bei ungeradem Betrag wird abgerundet; die Rundung ist nicht im Gesetz
geregelt (Lesart). -/
def gemeindeanteilCent (tag : Datum) (kostenCent : Nat) : Option Nat :=
  geltend tag (kostenCent / 2)

/-- Der Gemeindeanteil ist nie größer als der Restanteil des Landes (beide Teile ergeben die Kosten). -/
theorem gemeindeanteil_nicht_mehr_als_land (tag : Datum) (k g : Nat) (h : gemeindeanteilCent tag k = some g) : g ≤ k - g := by
  unfold gemeindeanteilCent geltend at h
  split at h
  · injection h with h
    omega
  · cases h

/-- Bei geradem Betrag ist der Gemeindeanteil ab dem Geltungsbeginn genau die Hälfte der Kosten. -/
theorem gemeindeanteil_gerade (tag : Datum) (hg : Datum.le geltungsbeginn tag = true) (k : Nat) (h : k % 2 = 0) :
    ∃ g, gemeindeanteilCent tag k = some g ∧ 2 * g = k := by
  refine ⟨k / 2, ?_, by omega⟩
  simp [gemeindeanteilCent, geltend, hg]

example : (50000 : Nat) ≤ 100001 - 50000 := gemeindeanteil_nicht_mehr_als_land ⟨2026, 6, 1⟩ 100001 50000 (by decide)
example : ∃ g, gemeindeanteilCent ⟨2026, 6, 1⟩ 100000 = some g ∧ 2 * g = 100000 := gemeindeanteil_gerade _ (by decide) _ rfl

/-- Beispiel: 1 000,00 Euro Kosten ergeben 500,00 Euro für die Gemeinde. -/
example : gemeindeanteilCent ⟨2026, 6, 1⟩ 100000 = some 50000 := by decide

/-- § 12 Abs 2 K-RDG: Geldstrafe bis 2 180 Euro, in Cent 218 000 (nur eine Obergrenze; eine Untergrenze nennt die Vorschrift nicht). -/
def geldstrafeMaxCent : Nat := 218000

/-- Die Geldstrafe ist nach oben begrenzt. -/
def geldstrafeHoechstens (tag : Datum) (cent : Nat) : Option Bool :=
  geltend tag (cent ≤ geldstrafeMaxCent)

/-- Grenze der Obergrenze: 218 000 Cent zulässig, 218 001 nicht. -/
theorem geldstrafe_hoechstens :
    geldstrafeHoechstens ⟨2026, 6, 1⟩ 218000 = some true ∧ geldstrafeHoechstens ⟨2026, 6, 1⟩ 218001 = some false := by decide

end AustrianLawLean.KtnRDG.Rettungsdienst
