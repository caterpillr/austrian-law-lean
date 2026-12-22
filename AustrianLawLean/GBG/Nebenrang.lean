import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Nebengebühren im Rang: Kosten, Zinsen und wiederkehrende Leistungen (GBG §§ 16, 17, 18)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 16 (`NOR12025532`), § 17 (`NOR12025533`), § 18 (`NOR12025534`).

Zitate:
* **§ 16 GBG:** „Das für eine Forderung erworbene Pfandrecht kommt, abgesehen von besonderen Bestimmungen, auch den Prozeß- und Exekutionskosten zu.“
* **§ 17 GBG:** „Dreijährige Rückstände von Zinsen, die aus einem Vertrag oder aus dem Gesetze gebühren, genießen gleichen Rang mit dem Kapital.“
* **§ 18 GBG:** „Den drei Jahre rückständigen Ansprüchen auf jährliche Renten, Unterhaltsgelder und andere wiederkehrende Zahlungen gebührt der gleiche Rang, der dem Bezugsrechte selbst zukommt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, Abfrage „GBG § n“, höchstens zehn Treffer je Paragraph; mehr Treffer wurden nicht gelesen). Die Rechtssätze sind zum Teil zu früheren Fassungen ergangen.

* **RS0060466** (`ECLI:AT:OGH0002:1971:RS0060466`): Lesart zu § 16 (`prozessUndExekutionskosten`): andere Kosten sichert die Nebengebührenkaution. »Das für eine Forderung erworbene Pfandrecht kommt auch den Prozeßkosten und Exekutionskosten zu, die aus Anlaß der Sicherstellung und Einbringung der Hypothekarforderung aufgelaufen sind. Zur Sicherstellung aller anderen wegen der eingetragenen Forderung erwachsenden Kosten dient die Nebengebührenkaution.«
* **RS0060598** (`ECLI:AT:OGH0002:1955:RS0060598`): Zu § 16, nur zitiert: Kosten des Titelprozesses bei Rechtfertigung der Vormerkung. »Bei Rechtfertigung der Vormerkung kommt das Pfandrecht für die Hauptforderung gemäß § 16 GBG auch allen Prozeßkosten und Exekutionskosten und daher auch den einen Teil der Prozeßkosten bildenden Kosten des Berufungsverfahrens im Titelprozeß zu.«
* **RS0107207** (`ECLI:AT:OGH0002:1997:RS0107207`): nicht einschlägig: Anmerkung der Ausschlussklage nach WEG.
* **RS0107208** (`ECLI:AT:OGH0002:1997:RS0107208`): nicht einschlägig: Anmerkung der Ausschlussklage nach WEG.
* **RS0107209** (`ECLI:AT:OGH0002:1997:RS0107209`): nicht einschlägig: Ausschlussanspruch nach § 22 WEG.
* **RS0109012** (`ECLI:AT:OGH0002:1997:RS0109012`): nicht modelliert: Nebengebührensicherstellung im Rang einer Anmerkung.
* **RS0060602** (`ECLI:AT:OGH0002:1927:RS0060602`): Lesart zu § 17 (`zinsenImKapitalrang`): »Dreijährige, aus dem Gesetze gebührende Zinsen genießen nach § 17 GBG den Rang des Kapitals, nicht aber rechtsgeschäftliche Zinsen, für die ein Pfandrecht nicht gemäß § 14 GBG begründet wurde.«
* **RS0003420** (`ECLI:AT:OGH0002:1937:RS0003420`): Lesart zu § 17 und § 14 Abs 1 (`zinsPfandrechtBegruendet`,
  `GBG.Hypothek.pfandbetragGenuegt`): »Bei einer Kredit - oder Kautionshypothek darf der Höchstbetrag durch Nebengebühren
  nicht überschritten werden; die besondere Eintragung eines Pfandrechtes für Zinsen einer solchen Hypothek ist
  unzulässig. Falls sie dennoch erfolgt ist, kommt ihr für die Meistbotsverteilung keine rechtliche Wirkung zu.«
* **RS0011351** (`ECLI:AT:OGH0002:1990:RS0011351`): Zu § 17, nur zitiert: »In den Gesamtrahmen, mit dessen voller Ausnützung die Nachhypothekare rechnen müssen, fallen auch die drei Jahre rückständigen verbücherten vertraglichen Zinsen (§14 Abs 1, 17 GBG) und die Nebengebührensicherstellung.«
* **RS0011464** (`ECLI:AT:OGH0002:1990:RS0011464`): nicht modelliert: Ausnützung des Ranges einer Höchstbetragshypothek.
* **RS0060606** (`ECLI:AT:OGH0002:1965:RS0060606`): Zu § 17, nur zitiert: keine Aufstockung der Hypothek um rückständige Zinsen. »§ 17 GBG gibt dem Pfandgläubiger kein Recht, seine Hypothek mit dem ursprünglichen Rang in der Höhe der jeweils rückständigen Zinsen aufzustocken.«

**VwGH und VfGH:** Die Abfragen („GBG § n“, 22. Dezember 2026, nur Rechtssätze) ergaben zu diesen Paragraphen keine Treffer.

Für § 18 ergab die Abfrage am 22. Dezember 2026 keine Treffer.

## Spannungen

Keine dokumentierte Abweichung zwischen Wortlaut und Rechtsprechung in den gerechneten Fragen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 17 sagt nicht, ab welchem Tag die drei Jahre zurückgerechnet werden. Der Stichtag ist Eingabe (bei der
  Verteilung nach der Zwangsversteigerung der Tag der Erteilung des Zuschlags, § 216 Abs 2 EO, siehe `EO.Rang215`).
* Am dritten Jahrestag vor dem Stichtag fällig: offen (wie `EO.Rang215`).

## Befunde

* **Nur eingetragene vertragliche Zinsen (`vertragszinsen_ohne_eintragung`):** Gesetzliche Zinsen brauchen keine
  Eintragung, vertragliche schon, außer bei der Höchstbetragshypothek. `EO.Rang215` rechnet mit derselben Regel.
* **Ältere Rückstände bleiben offen (`dreijahres_grenze`):** § 17 gibt ihnen den Kapitalrang nicht, sagt aber nicht,
  dass sie nie einen haben (bei der Höchstbetragshypothek haben sie ihn nach RS0003456; die Spannung steht in
  `EO.Rang215`, hier offen).

## Annahmen

* Drei Jahre als 36 Monate zurück (`DatumZurueck.monateZurueck`); am Monatsende der letzte Tag des Zielmonats.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`kommtPfandrechtZu`, `zinsPfandrechtBegruendet`, `zinsenImKapitalrang`): 21 Mutanten, 20 gültig, 19 getötet,
1 überlebt, 1 ungültig. Der Überlebende vertauscht Zinsfuß und Höchstbetrag beim Aufruf von `zinsPfandrechtBegruendet`; gleichwertig,
weil beide dort mit `||` verbunden sind.

## Nicht modelliert

Die ‚besonderen Bestimmungen‘ des § 16, die Berechnung der Zinsbeträge, die Verteilung des Meistbots (§§ 216, 217
EO, `EO.Rang215`), die Nebengebührensicherstellung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17, 18 GBG, OGH RS0060466, RS0060602, RS0003420 | `vertragszinsen_ohne_eintragung`, `dreijahres_grenze`, `kosten_im_pfandrecht`

namespace AustrianLawLean.GBG.Nebenrang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Nebenforderungen, nach denen § 16 gefragt werden kann. -/
inductive Nebenforderung where
  | prozesskosten
  | exekutionskosten
  | sonstigeKosten
  deriving DecidableEq, Repr

/-- § 16: Kommt das Pfandrecht auch dieser Nebenforderung zu? Prozess- und Exekutionskosten, die aus Anlass der
    Sicherstellung und Einbringung der Hypothekarforderung aufgelaufen sind (OGH RS0060466): ja; sonst und für andere
    Kosten sagt § 16 nichts (dafür die Nebengebührenkaution).
    @key 10001941/p16/t1 -/
def kommtPfandrechtZu (art : Nebenforderung) (ausAnlassSicherstellungOderEinbringung : Bool) : Wertung :=
  match art with
  | .prozesskosten | .exekutionskosten => if ausAnlassSicherstellungOderEinbringung then .ja else .offen
  | .sonstigeKosten => .offen

/-- Ist eine Leistung (fällig am Tag) ein Rückstand aus den drei Jahren vor dem Stichtag? Fällig nicht vor dem Stichtag: kein Rückstand (nein); nach dem dritten Jahrestag zurück: ja; davor: nein; genau am Jahrestag offen.
    * Keine eigene Stelle; Baustein für §§ 17 und 18. -/
def dreiJahresRueckstand (faellig stichtag : Datum) : Wertung :=
  if !Datum.lt faellig stichtag then .nein
  else
    let grenze := monateZurueck stichtag 36
    if Datum.lt grenze faellig then .ja
    else if Datum.lt faellig grenze then .nein else .offen

/-- Woraus die Zinsen gebühren (§ 17). -/
inductive Zinsgrund where
  | gesetz
  | vertrag
  deriving DecidableEq, Repr

/-- Ist für Zinsen dieses Grundes ein Pfandrecht begründet? Gesetzliche Zinsen ja; vertragliche nur, wenn der Zinsfuß
    eingetragen ist (§ 14 Abs 1) oder die Forderung durch eine Höchstbetragshypothek gesichert ist, bei der ein eigenes
    Zinsenpfandrecht gar nicht eingetragen wird (OGH RS0003420).
    * Keine eigene Stelle; Baustein für `zinsenImKapitalrang` und `EO.Rang215.prioritaetNach216`. -/
def zinsPfandrechtBegruendet (grund : Zinsgrund) (zinsfussEingetragen hoechstbetrag : Bool) : Bool :=
  grund = .gesetz || zinsfussEingetragen || hoechstbetrag

/-- § 17: Genießen die Zinsen (fällig am Tag) den Rang des Kapitals? Ohne Pfandrecht nein (OGH RS0060602). Sonst aus den
    drei Jahren ja; ältere und noch nicht fällige: § 17 sagt nichts (bei der Höchstbetragshypothek haben ältere nach OGH
    RS0003456 gleichen Rang, über den Wortlaut hinaus; offen).
    @key 10001941/p17/t1 -/
def zinsenImKapitalrang (grund : Zinsgrund) (zinsfussEingetragen hoechstbetrag : Bool) (faellig stichtag : Datum) : Wertung :=
  if !zinsPfandrechtBegruendet grund zinsfussEingetragen hoechstbetrag then .nein
  else if dreiJahresRueckstand faellig stichtag = .ja then .ja else .offen

/-- § 18: Gebührt der Leistung (Rente, Unterhaltsgeld, andere wiederkehrende Zahlung) der Rang des Bezugsrechts? Aus den drei Jahren ja; sonst sagt § 18 nichts.
    @key 10001941/p18/t1 -/
def leistungImRangDesBezugsrechts (faellig stichtag : Datum) : Wertung :=
  if dreiJahresRueckstand faellig stichtag = .ja then .ja else .offen

/-- § 16 an den drei Arten, mit und ohne Anlass. -/
theorem kosten_im_pfandrecht :
    kommtPfandrechtZu .prozesskosten true = .ja ∧ kommtPfandrechtZu .exekutionskosten true = .ja ∧
      kommtPfandrechtZu .prozesskosten false = .offen ∧ kommtPfandrechtZu .exekutionskosten false = .offen ∧
      kommtPfandrechtZu .sonstigeKosten true = .offen := by decide

/-- Stichtag 8. 12. 2026: am Tag des Stichtags kein Rückstand, 9. 12. 2023 in den drei Jahren, 8. 12. 2023 genau am Jahrestag, 7. 12. 2023 älter. -/
theorem dreijahres_grenze :
    dreiJahresRueckstand ⟨2026, 12, 8⟩ ⟨2026, 12, 8⟩ = .nein ∧ dreiJahresRueckstand ⟨2026, 12, 7⟩ ⟨2026, 12, 8⟩ = .ja ∧
      dreiJahresRueckstand ⟨2023, 12, 9⟩ ⟨2026, 12, 8⟩ = .ja ∧ dreiJahresRueckstand ⟨2023, 12, 8⟩ ⟨2026, 12, 8⟩ = .offen ∧
      dreiJahresRueckstand ⟨2023, 12, 7⟩ ⟨2026, 12, 8⟩ = .nein ∧ dreiJahresRueckstand ⟨2025, 2, 28⟩ ⟨2028, 2, 29⟩ = .offen ∧
      dreiJahresRueckstand ⟨2025, 3, 1⟩ ⟨2028, 2, 29⟩ = .ja := by decide

/-- § 17: Ohne Eintragung des Zinsfußes haben vertragliche Zinsen den Rang nicht, gesetzliche schon; bei der
    Höchstbetragshypothek braucht es keinen eingetragenen Zinsfuß. -/
theorem vertragszinsen_ohne_eintragung :
    zinsenImKapitalrang .vertrag false false ⟨2025, 1, 1⟩ ⟨2026, 12, 8⟩ = .nein ∧
      zinsenImKapitalrang .vertrag true false ⟨2025, 1, 1⟩ ⟨2026, 12, 8⟩ = .ja ∧
      zinsenImKapitalrang .vertrag false true ⟨2025, 1, 1⟩ ⟨2026, 12, 8⟩ = .ja ∧
      zinsenImKapitalrang .vertrag false true ⟨2020, 1, 1⟩ ⟨2026, 12, 8⟩ = .offen ∧
      zinsenImKapitalrang .gesetz false false ⟨2025, 1, 1⟩ ⟨2026, 12, 8⟩ = .ja ∧
      zinsenImKapitalrang .gesetz false false ⟨2020, 1, 1⟩ ⟨2026, 12, 8⟩ = .offen := by decide

/-- § 18 in und außerhalb der drei Jahre. -/
theorem renten_im_bezugsrang :
    leistungImRangDesBezugsrechts ⟨2024, 1, 1⟩ ⟨2026, 12, 8⟩ = .ja ∧
      leistungImRangDesBezugsrechts ⟨2022, 1, 1⟩ ⟨2026, 12, 8⟩ = .offen := by decide

end AustrianLawLean.GBG.Nebenrang
