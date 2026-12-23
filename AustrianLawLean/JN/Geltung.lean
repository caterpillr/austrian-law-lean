import AustrianLawLean.Grundlagen.Datum

/-!
# Zeitlicher Anwendungsbereich (§§ 7a, 8a, 15, 27a, 28 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`). Gemeinsame Stichtage der Module zu §§ 1 bis 28; die
Übergangsbestimmungen stehen in den Schlussbestimmungen der Novellen.

* Wertgrenze des § 7a: Art. 12 der Novelle BGBl. I Nr. 52/2009 ist anzuwenden, wenn die Klage oder der verfahrenseinleitende Antrag nach dem 30. Juni 2009
  eingebracht wird; Art. 96 Z 13 BGBl. I Nr. 98/2001 für Klagen nach dem 31. Dezember 2001; Art. XXXII Z 8 BGBl. I Nr. 140/1997 (WGN 1997) für
  Einbringungen nach dem 31. Dezember 1997.
* § 8a: BGBl. I Nr. 111/2010 ist anzuwenden, ‚wenn das Datum der Entscheidung erster Instanz nach dem 30. April 2011 liegt‘.
* Laienrichter: die Fassung der Zivilverfahrens-Novelle 2022 (BGBl. I Nr. 61/2022) gilt für nach dem 30. April 2022 zu bestellende fachkundige
  Laienrichter; § 15 Abs 4 in der Fassung BGBl. I Nr. 50/2025 seit 1. September 2025.

## Rechtsprechung

Zum Übergangsrecht der §§ 7a, 8a, 15, 27a und 28 wurde mit ‚§ 7a JN‘ und ‚Übergang oder Novelle‘ gesucht (0 Treffer); sonst nicht abgefragt. VwGH und VfGH:
nicht abgefragt.

## Spannungen

Keine gefunden.

## Befunde

Die ältesten im RIS gelesenen Fassungen der §§ 1 bis 4 gelten seit 1. März 1993 (BGBl. Nr. 91/1993). Die §§ 27a und 28 in ihrer heutigen Gestalt gelten für
Einbringungen ab 1. Jänner 1998.

## Annahmen

Ein Tag der Einbringung oder Entscheidung wird als Kalendertag übergeben; Postlauf und Zustellung sind nicht Teil dieser Stichtage.

## Nicht modelliert

Übergangsrecht für Fassungen vor dem jeweils ältesten gelesenen Stand.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.JN.Geltung

open AustrianLawLean.Grundlagen (Datum)

/-- Ältester gelesener Stand der §§ 1 bis 4 (BGBl. Nr. 91/1993). -/
def standParagraphEinsBisVier : Datum := ⟨1993, 3, 1⟩

/-- WGN 1997: Einbringungen ab diesem Tag (§§ 7a, 27a, 28). -/
def wgn1997 : Datum := ⟨1998, 1, 1⟩

/-- Art. XXXII Z 8 BGBl. I Nr. 140/1997 (`NOR12160346`): Die §§ 29, 32, 42 bis 44, 49, 51, 52, 56 und 104 JN in der Fassung der WGN 1997
    gelten für Verfahren, in denen die Klage oder der verfahrenseinleitende Antrag nach dem 31. Dezember 1997 angebracht wird.
@key 10001697/art32@NOR12160346/z8/satz1 -/
def angebrachtNachWgn1997 (klageAm : Datum) : Bool := Datum.le wgn1997 klageAm

/-- Ab diesem Tag zu bestellende fachkundige Laienrichter fallen unter die §§ 15 bis 18 in der Fassung der ZVN 2022. -/
def zvn2022Bestellung : Datum := ⟨2022, 5, 1⟩

/-- § 15 Abs 4 in der Fassung BGBl. I Nr. 50/2025. -/
def gelöbnis2025 : Datum := ⟨2025, 9, 1⟩

/-- § 8a: Entscheidung erster Instanz nach dem 30. April 2011. -/
def gebuehrenRechtsmittel : Datum := ⟨2011, 5, 1⟩

/-- Die Stichtage an ihren Grenzen: der Vortag liegt davor, der Tag selbst nicht. -/
theorem jn_stichtage_grenzen :
    Datum.lt ⟨1993, 2, 28⟩ standParagraphEinsBisVier = true ∧ Datum.le standParagraphEinsBisVier ⟨1993, 3, 1⟩ = true ∧
      Datum.lt ⟨1997, 12, 31⟩ wgn1997 = true ∧ Datum.le wgn1997 ⟨1998, 1, 1⟩ = true ∧
      Datum.lt ⟨2022, 4, 30⟩ zvn2022Bestellung = true ∧ Datum.le zvn2022Bestellung ⟨2022, 5, 1⟩ = true ∧
      Datum.lt ⟨2025, 8, 31⟩ gelöbnis2025 = true ∧ Datum.le gelöbnis2025 ⟨2025, 9, 1⟩ = true ∧
      Datum.lt ⟨2011, 4, 30⟩ gebuehrenRechtsmittel = true ∧ Datum.le gebuehrenRechtsmittel ⟨2011, 5, 1⟩ = true := by decide

/-- Der Grenztag der Übergangsbestimmung: eine Klage vom 31. Dezember 1997 fällt unter das alte Recht, eine vom Tag danach unter das neue. -/
theorem jn_wgn1997_klagetag :
    angebrachtNachWgn1997 ⟨1997, 12, 31⟩ = false ∧ angebrachtNachWgn1997 ⟨1998, 1, 1⟩ = true := by decide

end AustrianLawLean.JN.Geltung
