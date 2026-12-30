import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Verkehrsanschlussabgabe: Schwelle, Mindestbetrag, Zahlungspflicht (§§ 32 bis 35 ÖPNRV-G 1999)

Fassung: RIS, Gesamtfassung des Öffentlichen Personennah- und Regionalverkehrsgesetzes 1999
(Gesetzesnummer 20000097), geltende Fassung am 29. Dezember 2026, CC BY 4.0. Dokumentnummern:
§ 32 `NOR40000888` (seit 1. Jänner 2000), § 33 `NOR40000889` (seit 1. Jänner 2000), § 34
`NOR40026652` (seit 1. Jänner 2002; die Fassung 2000 bis 2001 ist `NOR40000890`, nicht modelliert),
§ 35 `NOR40000891` (seit 1. Jänner 2000).

Zitate:
* **§ 32 Abs 1:** „Die Gemeinden werden ermächtigt, durch Beschluß der Gemeindevertretung eine flächenbezogene
  Abgabe zur Deckung der mit dem Anschluß von öffentlichen Verkehrsmitteln an Betriebsansiedlungen verbundenen
  Kosten auszuschreiben (Verkehrsanschlußabgabe).“
* **§ 32 Abs 2:** „Unter Betriebsansiedlung im Sinne dieses Abschnittes sind gewerbliche Betriebsanlagen
  (Einzel- oder Gesamtanlagen, […]) mit einer Fläche (Grund- und Geschoßfläche) von mehr als 10 000 m2 zu verstehen,
  wenn sie infolge der Art oder des Umfanges ihres Unternehmenszweckes geeignet sind, einen wesentlich erhöhten
  Kundenstrom zu bewirken.“
* **§ 32 Abs 3:** „Unter gewerblichen Betriebsanlagen im Sinne des Abs. 2 sind zu verstehen a) Betriebsanlagen des
  Gewerbes, die aus mehreren Bauobjekten bestehen, auf Grund der betriebsorganisatorischen oder funktionellen Einheit
  jedoch in einem räumlichen Naheverhältnis stehen oder b) mehrere innerhalb eines einzigen Bauobjektes gelegene
  Betriebsanlagen des Gewerbes.“
* **§ 33:** „Die Abgabe ist sowohl von im Zeitpunkt der Ausschreibung bestehenden als auch von künftig zu errichtenden
  Betriebsansiedlungen zu erheben.“
* **§ 34:** „Die Abgabe ist monatsweise oder einmalig in einer Höhe zu erheben, daß deren Ertrag die geschätzten Kosten
  (einschließlich Finanzierungskosten) a) für die Errichtung des öffentlichen Verkehrsmittels zu den Betriebsanlagen,
  b) für die dafür erforderlichen zusätzlichen Fahrbetriebsmittel […] abzudecken in der Lage ist. Sie hat jedoch
  mindestens 0,07 Euro pro Quadratmeterfläche und Kalendermonat zu betragen.“
* **§ 35 Abs 1 und 2:** „Die Abgabe ist entweder von den Betreibern oder von den zivilrechtlichen Eigentümern der
  Betriebsanlagen zu entrichten.“ „Die Verpflichtung zur Entrichtung der Abgabe entfällt, wenn die Betreiber oder die
  zivilrechtlichen Eigentümer der Betriebsanlagen einen entsprechenden Verkehrsdienst mit Anbindung an ein öffentliches
  Verkehrsmittel selbst errichten und durchführen oder errichten und durchführen lassen.“

Lesarten (nicht im Wortlaut entschieden):
* **Gesamtanlage (§ 32 Abs 3):** Die Fläche einer Betriebsansiedlung ist die Summe der Flächen aller Betriebsanlagen, die
  nach Abs 3 eine Einheit bilden. Ob Teilanlagen eine Einheit sind, ist eine Tatfrage, die der Aufrufer angibt
  (`Betriebsansiedlung.flaecheM2`); das Modell prüft die Naheverhältnisse nicht. Abs 3 lit b (mehrere Betriebsanlagen
  in einem Bauobjekt) verlangt nach dem Wortlaut keine Einheit; das Modell führt auch diesen Fall über die Summe.
* **Mindestbetrag bei einmaliger Erhebung (§ 34):** Der Satz „pro Kalendermonat“ passt nur zur monatsweisen Erhebung.
  Für die einmalige Erhebung gibt `mindestMonatCent` nur den Monatsbetrag; die Gesamtsumme bleibt offen.
* **Kostendeckung (§ 34):** Der Wortlaut verlangt, dass der Ertrag die Kosten abdecken kann. Das Modell rechnet keine
  Kosten; die Kostendeckung steht nur im Wortlaut und nicht im Code. Gerechnet ist nur der Mindestbetrag; eine Obergrenze
  entnimmt das Modell dem Wortlaut nicht.
* **Grund- und Geschoßfläche (§ 32 Abs 2):** Ob die beiden Flächen zusammenzuzählen sind, sagt der Wortlaut nicht; der Aufrufer
  gibt die maßgebliche Fläche an.
* **Bestehende Anlagen (§ 33):** Die Abgabe trifft bestehende und künftige Ansiedlungen; das Modell unterscheidet sie nicht.

## Geltungsbeginn

Die Zahl 7 Cent je Quadratmeter und Monat steht in § 34 seit 1. Jänner 2002 (`NOR40026652`). Die Fassung vom
1. Jänner 2000 bis 31. Dezember 2001 (`NOR40000890`) verlangte „mindestens 1 Schilling pro Quadratmeterfläche und
Kalendermonat“ (RIS, Abruf am 29. Dezember 2026); sie ist eine andere Zahl in einer anderen Währung und wird hier
nicht umgerechnet. Für Stichtage vor dem 1. Jänner 2002 liefert `mindestMonatCent` deshalb `none`. §§ 32, 33 und 35
stehen seit 1. Jänner 2000 unverändert (je eine Fassung im RIS, ohne Änderung in der Liste der Fassungen).
Das bestätigt § 38 Abs 2 (`NOR40170113`): „§ 24 Abs. 2, § 26 Abs. 3 und § 34 in der Fassung des Bundesgesetzes BGBl. I Nr. 32/2002
treten mit 1. Jänner 2002 in Kraft.“ Für § 34 gilt also der 1. Jänner 2002 als Beginn der Fassung.

## Rechtsprechung

Wortabfrage „Verkehrsanschlußabgabe“ (Justiz, VwGH, VfGH, LVwG; Rechtssätze und Entscheidungstexte; RIS-Abfrage am
29. Dezember 2026): keine Treffer. Dieses Modul zitiert keinen Rechtssatz.

## Befunde

* `abgabeFaehig`: Bis einschließlich 10 000 m2 ist eine Betriebsansiedlung nicht abgabepflichtig (allgemein
  `schwelle_allgemein`; Beispiel `schwelle_nein`),
  ab 10 001 m2 hängt es am Kundenstrom (`schwelle_ja`, `schwelle_offen`). Die Grenze ist „mehr als“, nicht „mindestens“.
* `mindestMonatCent`: Der Mindestbetrag ist 7 Cent je m2 und Monat, für 10 001 m2 also 70 007 Cent im Monat
  (`mindest_10001`); vor dem 1. Jänner 2002 gibt es kein Ergebnis (`mindest_vor_2002`).
* `zahlungspflicht`: Wer den Verkehrsdienst selbst errichtet und durchführt, schuldet die Abgabe nicht (`selbst_entfaellt`,
  allgemein `selbst_allgemein`). Sonst folgt die Pflicht der Abgabepflicht der Anlage (`fremd_ja`).

## Nicht modelliert

* § 31 (Qualitätskriterien für Bundesmittel), §§ 24 und 25 (Bundesmittel; § 26 Abs 3 und 4 und § 30b Abs 2 stehen im Modul
  `AustrianLawLean.OePNRV.Bundesmittel`), §§ 29 bis 30c (Schüler- und Lehrlingsfreifahrt,
  Sondertarife, Transparenz): keine Abgabe, nicht Ziel dieses Moduls.
* § 32 Abs 1 (Ausschreibung durch die Gemeinde): nur als Eingabe `beschlossen`, nicht die Gemeindeordnung.
* Gewerbliche Betriebsanlage (§ 32 Abs 2 und 3): als Voraussetzung angenommen, nicht als Eingabe geprüft.
* § 36 (Zuordnung zur Gemeinde des Wirkungsbereichs, bei Lage in mehreren Gemeinden), § 37 (eigener Wirkungsbereich
  der Gemeinden): Zuständigkeit, kein Rechenwert; das Modell prüft keine Gemeindezuordnung.
* § 38 Abs 1 (Inkrafttreten 1. Jänner 2000), § 38a (Verweisungen), § 39 und § 40 (Vollziehung): Verfahrens- und
  Organisationsrecht.
* § 34: Höhe der geschätzten Kosten, Finanzierungskosten, Einmalbetrag über die Monate, Abgabenverfahren.
* Landesrecht: Abgabenordnungen der Länder und Gemeinden, Bescheide, Verjährung, Rechtsmittel (Landesrecht).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 32 bis 35 ÖPNRV-G (Verkehrsanschlussabgabe, Schwelle, Mindestbetrag seit 2002) | `schwelle_nein`, `mindest_10001`

namespace AustrianLawLean.OePNRV.Verkehrsanschluss

open AustrianLawLean.Grundlagen

/-- § 32 Abs 2: Schwelle „mehr als 10 000 m2“, in Quadratmetern (Grund- und Geschoßfläche). -/
def flaechenSchwelle : Nat := 10000

/-- Eine Betriebsansiedlung nach § 32 Abs 2 und 3 (Gesamtanlage nach der Lesart oben). -/
structure Betriebsansiedlung where
  /-- Grund- und Geschoßfläche in Quadratmetern (Summe der Gesamtanlage). Tatsache, Pflichtfeld. -/
  flaecheM2 : Nat
  /-- § 32 Abs 2 zweiter Halbsatz: „geeignet …, einen wesentlich erhöhten Kundenstrom zu bewirken“.
      Eine Wertung, keine Tatsache; Pflichtfeld, ohne Voreinstellung. -/
  kundenstrom : Wertung.Wertung

namespace Betriebsansiedlung

/-- § 32 Abs 2: Eine Anlage bis 10 000 m2 ist nach dem Wortlaut nicht abgabepflichtig (nein, feststehend);
darüber hängt es an der Wertung zum Kundenstrom. -/
def abgabeFaehig (b : Betriebsansiedlung) : Wertung.Wertung :=
  if b.flaecheM2 > flaechenSchwelle then b.kundenstrom else Wertung.Wertung.nein

end Betriebsansiedlung

/-- § 34 Satz 2: „mindestens 0,07 Euro pro Quadratmeterfläche und Kalendermonat“, in Cent. -/
def mindestCentProM2Monat : Nat := 7

/-- Der Mindestbetrag je Kalendermonat in Cent (§ 34 Satz 2) für eine abgabepflichtige Anlage (die Schwelle prüft
diese Funktion nicht), gültig ab dem 1. Jänner 2002
(siehe Geltungsbeginn). Vor diesem Tag `none`. -/
def mindestMonatCent (stichtag : Datum) (flaecheM2 : Nat) : Option Nat :=
  if Datum.le { jahr := 2002, monat := 1, tag := 1 } stichtag then
    some (flaecheM2 * mindestCentProM2Monat)
  else
    none

/-- § 35 Abs 2: Wer den Verkehrsdienst selbst errichtet und durchführt oder errichten und durchführen lässt,
schuldet die Abgabe nicht. Lesart: ‚entsprechender Verkehrsdienst‘ (Wortlaut: „entsprechenden Verkehrsdienst“) ist als Tatsache eingegeben (Pflichtfeld). -/
structure Pflichtiger where
  selbstVerkehrsdienst : Bool

/-- § 35 Abs 1 und 2: Zahlungspflicht des Betreibers oder Eigentümers. Ohne Eigenverkehrsdienst folgt
die Pflicht der Abgabepflicht der Anlage (§ 32 Abs 2). -/
def zahlungspflicht (b : Betriebsansiedlung) (p : Pflichtiger) : Wertung.Wertung :=
  if p.selbstVerkehrsdienst then Wertung.Wertung.nein else b.abgabeFaehig

/-- § 32 Abs 1: Die Abgabe wird nur ausgeschrieben, wenn die Gemeindevertretung dies beschlossen hat (Tatsache,
bezogen auf den Stand der Ausschreibung). Ohne Beschluss gibt es keine Abgabe (nein). -/
def erhebung (beschlossen : Bool) (b : Betriebsansiedlung) (p : Pflichtiger) : Wertung.Wertung :=
  if beschlossen then zahlungspflicht b p else Wertung.Wertung.nein

/-! ## Sätze und Beispiele -/

/-- Grenze § 32 Abs 2 (letzter Wert, der nicht mehr erfasst ist): 10 000 m2 sind „nicht mehr als 10 000“. -/
theorem schwelle_nein : Betriebsansiedlung.abgabeFaehig { flaecheM2 := 10000, kundenstrom := .ja } = .nein := by
  decide

/-- Grenze § 32 Abs 2 (erster Wert über der Schwelle, 10 001 m2, mit bejahtem Kundenstrom). -/
theorem schwelle_ja : Betriebsansiedlung.abgabeFaehig { flaecheM2 := 10001, kundenstrom := .ja } = .ja := by
  decide

/-- Über der Schwelle, Kundenstrom offen: die Abgabe bleibt offen. -/
theorem schwelle_offen : Betriebsansiedlung.abgabeFaehig { flaecheM2 := 10001, kundenstrom := .offen } = .offen := by
  decide

/-- Rechenbeispiel zur Lesart Gesamtanlage: eine Teilanlage von 6 000 m2 allein. -/
example : Betriebsansiedlung.abgabeFaehig { flaecheM2 := 6000, kundenstrom := .ja } = .nein := by
  decide

/-- Rechenbeispiel: zwei solche Teile als eine Anlage von 12 000 m2. -/
example :
    Betriebsansiedlung.abgabeFaehig { flaecheM2 := 6000 + 6000, kundenstrom := .ja } = .ja := by
  decide

/-- Abgabepflicht nur über der Schwelle; allgemein: bis 10 000 m2 nie abgabepflichtig (§ 32 Abs 2). -/
theorem schwelle_allgemein (b : Betriebsansiedlung) (h : b.flaecheM2 ≤ flaechenSchwelle) :
    b.abgabeFaehig = .nein := by
  have hn : ¬ (b.flaecheM2 > flaechenSchwelle) := by
    unfold flaechenSchwelle at h ⊢
    omega
  unfold Betriebsansiedlung.abgabeFaehig
  simp [hn]

/-- § 35 Abs 2, allgemein: mit Eigenverkehrsdienst entfällt die Pflicht bei jeder Anlage. -/
theorem selbst_allgemein (b : Betriebsansiedlung) : zahlungspflicht b { selbstVerkehrsdienst := true } = .nein := by
  unfold zahlungspflicht
  rfl

/-- § 34 Satz 2 am Beispiel: 10 001 m2 zu 7 Cent, also 70 007 Cent je Kalendermonat (700,07 Euro). -/
theorem mindest_10001 : mindestMonatCent { jahr := 2026, monat := 12, tag := 29 } 10001 = some 70007 := by
  decide

/-- Geltungsbeginn: am 1. Jänner 2002 gilt der Betrag, am Tag davor nicht (`none`). -/
theorem mindest_am_stichtag : mindestMonatCent { jahr := 2002, monat := 1, tag := 1 } 1 = some 7 := by
  decide

theorem mindest_vor_2002 : mindestMonatCent { jahr := 2001, monat := 12, tag := 31 } 10001 = none := by
  decide

/-- § 35 Abs 2 am Beispiel: mit Eigenverkehrsdienst entfällt die Pflicht (allgemein `selbst_allgemein`). -/
theorem selbst_entfaellt :
    zahlungspflicht { flaecheM2 := 10001, kundenstrom := .ja } { selbstVerkehrsdienst := true } = .nein := by
  decide

/-- § 35 Abs 1: Ohne Eigenverkehrsdienst und mit bejahter Abgabepflicht ist die Pflicht ja. -/
theorem fremd_ja :
    zahlungspflicht { flaecheM2 := 10001, kundenstrom := .ja } { selbstVerkehrsdienst := false } = .ja := by
  decide

/-- § 32 Abs 1: ohne Beschluss der Gemeindevertretung keine Abgabe, auch wenn die Anlage sonst erfasst wäre. -/
theorem ohne_beschluss :
    erhebung false { flaecheM2 := 10001, kundenstrom := .ja } { selbstVerkehrsdienst := false } = .nein := by
  decide

/-- § 32 Abs 1 mit Beschluss: es gilt die Zahlungspflicht nach § 35. -/
theorem mit_beschluss :
    erhebung true { flaecheM2 := 10001, kundenstrom := .ja } { selbstVerkehrsdienst := false } = .ja := by
  decide

/-- § 35 Abs 1: Ohne Eigenverkehrsdienst folgt die Pflicht der Abgabepflicht (ausgewiesen: entfaltet die Definition). -/
theorem fremd_folgt (b : Betriebsansiedlung) : zahlungspflicht b { selbstVerkehrsdienst := false } = b.abgabeFaehig := rfl

end AustrianLawLean.OePNRV.Verkehrsanschluss
