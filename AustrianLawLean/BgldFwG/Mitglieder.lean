import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Feuerwehrgesetz 2019: Mitgliedschaft, Alter, Wahltermine und passives Wahlrecht

Fassung: RIS, Burgenländisches Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20001250, Bgld. Feuerwehrgesetz 2019, Bgld. FwG 2019, LGBl.Nr. 100/2019, in Kraft seit 1. Jänner 2020).
Dokumentnummern je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 24 Abs 1 Satz 1** (`LBG40021923`, gekürzt): „Auf Antrag von mindestens zehn Personen, die die Voraussetzungen gemäß § 41 Abs. 3 erfüllen, kann der Gemeinderat einer Gemeinde die Errichtung einer Freiwilligen Feuerwehr beschließen, […]“
* **§ 41 Abs 2 Satz 2** (`LBG40021940`): „Bei Minderjährigen ist die ausdrückliche schriftliche Zustimmung des gesetzlichen Vertreters erforderlich.“
* **§ 41 Abs 3** (`LBG40021940`): „Als aktive Feuerwehrmitglieder dürfen nur Personen aufgenommen oder von der Feuerwehrjugend übernommen werden, die 1. nicht bereits Mitglieder einer anderen Freiwilligen Feuerwehr im Burgenland
  sind, 2. für ihren Dienst in der Feuerwehr tauglich sind, 3. das 16. Lebensjahr vollendet haben, 4. in der Standortgemeinde oder in einer unmittelbar daran angrenzenden Gemeinde einen Wohnsitz haben und
  5. keine rechtskräftige Verurteilung durch ein inländisches Gericht a) wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer mehr als einjährigen Freiheitsstrafe oder einer mehr als
  sechsmonatigen unbedingten Freiheitsstrafe oder b) auch oder ausschließlich wegen der Delikte der §§ 169 und 201 bis 217 Strafgesetzbuch - StGB, BGBl. Nr. 60/1974, in der Fassung des Bundesgesetzes BGBl. I Nr. 70/2018,
  aufweisen.“
* **§ 41 Abs 4** (`LBG40021940`): „Jugendliche bis zur Vollendung des 16. Lebensjahres können zur Ausbildung und zur Vorbereitung auf den aktiven Feuerwehrdienst in die Feuerwehrjugend aufgenommen werden, sofern sie dafür
  gesundheitlich geeignet sind. Jugendliche treten spätestens mit 1. Jänner des der Vollendung des 16. Lebensjahres folgenden Jahres in den Aktivstand über; näheres ist in der Dienstordnung (§ 27) zu regeln.“
* **§ 41 Abs 5** (`LBG40021940`): „Aktive Feuerwehrmitglieder treten mit Ablauf des der Vollendung des 70. Lebensjahres folgenden Monats in den Reservestand über.“
* **§ 41 Abs 8** (`LBG40021940`): „Der Austritt eines Feuerwehrmitglieds ist mit Ende jedes Monats möglich.“
* **§ 41 Abs 10** (`LBG40021940`): „Zum Zwecke der Überprüfung der Voraussetzungen gemäß Abs. 3 Z 5 ist der Feuerwehrkommandant ermächtigt, vom Beitrittswerber oder vom Feuerwehrmitglied eine nicht älter als drei Monate
  zurückliegende Strafregisterbescheinigung gemäß § 10 Abs. 1 Strafregistergesetz 1968, BGBl. Nr. 277/1968, in der Fassung des Bundesgesetzes BGBl. I Nr. 32/2018, zu verlangen.“
  Satz 3: „Die Nichtvorlage der Strafregisterbescheinigung ist einer Verurteilung im Sinne des Abs. 3 Z 5 gleichzuhalten.“
* **§ 89 Abs 4** (`LBG40021988`): „Die Durchführung der in § 68 Abs. 2 Z 1 genannten Wahlen haben erstmals im Jahr 2021 stattzufinden. Die Durchführung der in § 68 Abs. 2 Z 2 und 3 genannten Wahlen haben erstmals im Jahr 2022 stattzufinden; die Funktionsperiode nach den erstmaligen
  in § 68 Abs. 2 Z 2 und 3 genannten Wahlen dauert fünf Jahre.“
* **§ 68** (`LBG40021967`): „(1) Die Funktionsperiode der zu wählenden Kommandanten und Kommandanten-Stellvertreter beträgt sechs Jahre. Die Funktionsperiode beginnt jeweils mit dem, dem letztmöglichen Wahltermin gemäß Abs. 2
  folgenden Kalendertag. (2) Die Wahl 1. der Feuerwehrkommandanten und der Feuerwehrkommandanten-Stellvertreter ist zwischen 1. Jänner und 28. Februar, 2. der Bezirksfeuerwehrkommandanten, der Bezirksfeuerwehrkommandanten-Stellvertreter
  und der Abschnittsfeuerwehrkommandanten ist zwischen 1. März und 30. April und 3. des Landesfeuerwehrkommandanten und der Landesfeuerwehrkommandanten-Stellvertreter ist zwischen 1. Mai und 30. Juni des jeweiligen Wahljahres abzuhalten.“
* **§ 69 Abs 1** (`LBG40021968`): „Das passive Wahlrecht für die Funktion eines Feuerwehrkommandanten oder Feuerwehrkommandanten-Stellvertreters (§ 35 Abs. 3) haben alle Feuerwehrmitglieder, 1. die im aktiven Dienst stehen, 2. die am
  Wahltag eine mindestens dreijährige aktive Dienstzeit in einer Feuerwehr, ausgenommen bei Neugründung, nachweisen können, 3. gegen die kein Wahlausschließungsgrund gemäß § 21 Landtagswahlordnung 1995 - LTWO 1995, LGBl. Nr. 4/1996,
  vorliegt, 4. für die ein gültiger Wahlvorschlag abgegeben worden ist und 5. die die in der Dienstordnung (§ 27) vorgeschriebene Ausbildung erfolgreich abgeschlossen haben oder diese binnen zwei Jahren nach der ersten Wahl nachholen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "Bgld. FwG 2019 §64" --gericht Vwgh` (0 Treffer) und `ris.py judikatur --suchworte "Feuerwehrgesetz Aufnahme Mitglied" --gericht Vwgh` (0 Treffer). Zu §§ 24, 41, 68 oder 69 wurde kein Rechtssatz gefunden. Dieses Modul trifft keine Rechtsprechungsaussage. Am 22. Dezember 2026 zusätzlich beim VwGH mit den Suchworten ‚Freiwillige Feuerwehr Mitglied Ausschluss‘ und ‚Freiwillige Feuerwehr Aufnahme‘ gesucht: keine Treffer.

## Befunde

* **Die ersten Perioden auf Bezirks- und Landesebene dauern nur fünf Jahre (`erste_periode_fuenf_jahre`):** Nach § 89 Abs 4 wurde auf Ortsebene erstmals 2021, auf Bezirks- und Landesebene erstmals 2022 gewählt, die Perioden nach den Wahlen 2022 dauern fünf statt sechs Jahre.
  Alle drei Ebenen wählen damit 2027 wieder (**Anwendung:** Wahljahre im Abstand der Periodendauer).
* **Die regelmäßigen Wahljahre sind keine Schaltjahre (`kein_regelwahljahr_schaltjahr`):** 2021, 2027, 2033 usw. sind ungerade. Das Wahlfenster der Ortsebene endet nach dem Wortlaut am 28. Februar (`wahltermin_fenster`); die zwei Lesarten des Periodenendes,
  die sich bei Wahlen außerhalb des Zyklus (Beispiele 2026 und 2028) um einen Tag trennen (`periodenende_lesarten`), stimmen für die Wahlen 2027 und 2033 überein (`periodenende_regelzyklus`).
* **Reservestand (`reserve_uebertritt_beispiele`):** Das aktive Mitglied tritt mit dem Ende des Monats nach dem Monat des 70. Geburtstags in den Reservestand über (**Lesart** von dem der Vollendung des 70. Lebensjahres folgenden Monat).
* **Jugend und Aktivstand (`aktivalter_grenzen`, `jugend_uebertritt_beispiele`):** Das aktive Alter beginnt mit dem 16. Geburtstag; der Übertritt aus der Feuerwehrjugend erfolgt spätestens am 1. Jänner des folgenden Jahres, also bis zu einem Jahr nach dem 16. Geburtstag.
* **Feststehend schlägt offen (`aufnahme_verurteilung_schlaegt_offen`):** Eine Verurteilung nach Abs 3 Z 5 macht die Aufnahme zu „nein“, auch bei offener Tauglichkeit.

**Annahmen:** Fristenden, die auf einen freien Tag fallen, bleiben hier unverschoben, wo keine Handlung fristgebunden ist (Austritt, Bescheinigung). Alter nach § 903 Satz 1 ABGB (mit Beginn des Geburtstags). Strafdauern in vollen Monaten und Resttagen; „Wohnsitz“ und die Verurteilung sind Tatsachen, die der Aufrufer feststellt.

## Nicht modelliert

* § 24 Abs 2 bis 7 (Auflösung, Zusammenschluss, Feuerwehrregister), §§ 22 bis 23, 25 bis 40, § 41 Abs 1, 2 (außer der Zustimmung bei Minderjährigen), 6, 7 und 9, §§ 42 bis 67 (auch die Tilgung einer Verurteilung und die Verschiebung der Nachholfrist des § 69 Abs 1 Z 5 bei einem freien Tag), §§ 69 Abs 2 bis 72, §§ 73 bis 75 (Ehrenmedaille), §§ 76 bis 84 (Datenschutz, Strafbestimmungen: siehe `BgldFwG.Kosten`).
* § 89 außer Abs 4 (Weitergelten alter Verordnungen und Funktionen, Vereinbarungen, Versicherungen).
* Der Beginn der Mitgliedschaft „rückwirkend mit dem Monatsersten“ (§ 41 Abs 2), Form der Zustimmung; was „tauglich“ ist (Wertung, hier Parameter); die Wahlausschließungsgründe der LTWO 1995.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 24, 41, 68, 69, 89 Bgld. FwG 2019 | `aufnahme_verurteilung_schlaegt_offen`, `kein_regelwahljahr_schaltjahr`, `periodenende_lesarten`

namespace AustrianLawLean.BgldFwG.Mitglieder

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 41 Abs 3: Aufnahme in den Aktivstand -/

/-- Eine Freiheitsstrafe in vollen Monaten und Resttagen. -/
structure Strafdauer where
  /-- Volle Monate. -/
  monate : Nat
  /-- Tage über die vollen Monate. -/
  tage : Nat
  deriving DecidableEq, Repr

/-- Die Strafdauer übersteigt `m` Monate: mehr als `m` volle Monate, oder `m` Monate und mindestens ein Tag. -/
def Strafdauer.uebersteigt (s : Strafdauer) (m : Nat) : Bool := decide (m < s.monate) || (s.monate == m && decide (0 < s.tage))

/-- Eine rechtskräftige Verurteilung durch ein inländisches Gericht (§ 41 Abs 3 Z 5). -/
structure Verurteilung where
  /-- Wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen. -/
  vorsaetzlich : Bool
  /-- Die verhängte Freiheitsstrafe (insgesamt). -/
  freiheitsstrafe : Strafdauer
  /-- Der unbedingte Teil der Freiheitsstrafe. -/
  unbedingt : Strafdauer
  /-- Auch oder ausschließlich wegen der Delikte der §§ 169 und 201 bis 217 StGB. -/
  katalogdelikt : Bool
  deriving DecidableEq, Repr

/-- § 41 Abs 3 Z 5: Die Verurteilung schließt aus: lit a vorsätzlich und mehr als einjährige Freiheitsstrafe oder mehr als sechsmonatige unbedingte Freiheitsstrafe; lit b Katalogdelikt. -/
def Verurteilung.schliesstAus (v : Verurteilung) : Bool :=
  (v.vorsaetzlich && (v.freiheitsstrafe.uebersteigt 12 || v.unbedingt.uebersteigt 6)) || v.katalogdelikt

/-- Ein Beitrittswerber um die aktive Mitgliedschaft. Tatsachen sind Pflichtfelder, die Tauglichkeit ist eine Wertung (Voreinstellung `offen`). -/
structure Werber where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Bereits Mitglied einer anderen Freiwilligen Feuerwehr im Burgenland (Z 1). -/
  schonMitgliedAnderswo : Bool
  /-- Wohnsitz in der Standortgemeinde oder in einer unmittelbar angrenzenden Gemeinde (Z 4). -/
  wohnsitzStandortOderAngrenzend : Bool
  /-- Rechtskräftige Verurteilungen (Z 5). -/
  verurteilungen : List Verurteilung
  /-- Eine verlangte Strafregisterbescheinigung wurde nicht vorgelegt (§ 41 Abs 10 Satz 3). -/
  bescheinigungNichtVorgelegt : Bool
  /-- Ausdrückliche schriftliche Zustimmung des gesetzlichen Vertreters liegt vor (§ 41 Abs 2; nur für Minderjährige von Belang). -/
  zustimmungVertreter : Bool
  /-- „für ihren Dienst in der Feuerwehr tauglich“ (Z 2, Wertung). -/
  tauglich : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 41 Abs 3 Z 3: Mindestalter 16 (vollendet). -/
def aktivalterErfuellt (geburt stichtag : Datum) : Bool := Datum.vollendetAmAnfang geburt stichtag 16

/-- Der letzte Tag des Monats, in dem `d` liegt. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 41 Abs 5: Übertritt in den Reservestand „mit Ablauf des der Vollendung des 70. Lebensjahres folgenden Monats“. **Lesart:** am letzten Tag des Monats, der auf den Monat des 70. Geburtstags folgt. -/
def reserveUebertritt (geburt : Datum) : Datum :=
  let g := Datum.geburtstag geburt 70
  monatsletzter (Datum.plusMonate ⟨g.jahr, g.monat, 1⟩ 1)

/-- § 41 Abs 2 und 3: Darf die Person am `stichtag` in den Aktivstand aufgenommen werden? Minderjährige nur mit Zustimmung; Z 1 bis 5 mit der Kleene-Verknüpfung verbunden; die Nichtvorlage der verlangten Bescheinigung steht einer Verurteilung gleich (Abs 10 Satz 3).
    Ein Höchstalter nennt Abs 3 nicht; nach dem Übertrittstag des Abs 5 (`reserveUebertritt`) bleibt eine sonst zulässige Aufnahme `offen`, weil aktive Mitglieder dann in den Reservestand übertreten und das Gesetz zu einer Neuaufnahme schweigt. -/
def aufnahme (w : Werber) (stichtag : Datum) : Wertung :=
  Wertung.und (if Datum.le stichtag (reserveUebertritt w.geburt) then .ja else .offen) <| Wertung.und (Wertung.ofBool !w.schonMitgliedAnderswo)
    (Wertung.und w.tauglich
      (Wertung.und (Wertung.ofBool (aktivalterErfuellt w.geburt stichtag))
        (Wertung.und (Wertung.ofBool w.wohnsitzStandortOderAngrenzend)
          (Wertung.ofBool (!(w.bescheinigungNichtVorgelegt || w.verurteilungen.any Verurteilung.schliesstAus) &&
            (Datum.vollendetAmAnfang w.geburt stichtag 18 || w.zustimmungVertreter))))))

/-- Hilfssatz: Ein feststehendes „nein“ links entscheidet die Kleene-Verknüpfung. -/
theorem und_nein_links (x : Wertung) : Wertung.und Wertung.nein x = Wertung.nein := by
  cases x <;> rfl

/-- Hilfssatz: Ein feststehendes „nein“ rechts entscheidet die Kleene-Verknüpfung. -/
theorem und_nein_rechts (x : Wertung) : Wertung.und x Wertung.nein = Wertung.nein := by
  cases x <;> rfl

/-- Befund (feststehend schlägt offen): Eine ausschließende Verurteilung macht die Aufnahme zu „nein“, auch wenn die Tauglichkeit offen ist. -/
theorem aufnahme_verurteilung_schlaegt_offen (w : Werber) (stichtag : Datum) (v : Verurteilung)
    (hv : v ∈ w.verurteilungen) (hs : v.schliesstAus = true) : aufnahme w stichtag = Wertung.nein := by
  have h : w.verurteilungen.any Verurteilung.schliesstAus = true := List.any_eq_true.mpr ⟨v, hv, hs⟩
  unfold aufnahme
  rw [h]
  simp only [Bool.or_true, Bool.not_true, Bool.false_and, Wertung.ofBool, und_nein_rechts]

example := aufnahme_verurteilung_schlaegt_offen ⟨⟨2000, 1, 1⟩, false, true, [⟨true, ⟨24, 0⟩, ⟨0, 0⟩, false⟩], false, false, .offen⟩ ⟨2026, 12, 13⟩
  ⟨true, ⟨24, 0⟩, ⟨0, 0⟩, false⟩ (by decide) (by decide)

/-- Beispiel (alle Ausgänge): Eine Person, geboren 2000, ohne Vorstrafen, tauglich, mit Wohnsitz in der Standortgemeinde: `ja`; bei offener Tauglichkeit `offen`; wenn sie schon Mitglied einer anderen Feuerwehr ist: `nein`; ohne die verlangte Bescheinigung ebenfalls `nein`. -/
theorem aufnahme_beispiele :
    aufnahme ⟨⟨2000, 1, 1⟩, false, true, [], false, false, .ja⟩ ⟨2026, 12, 13⟩ = Wertung.ja ∧
    aufnahme ⟨⟨2000, 1, 1⟩, false, true, [], false, false, .offen⟩ ⟨2026, 12, 13⟩ = Wertung.offen ∧
    aufnahme ⟨⟨2000, 1, 1⟩, true, true, [], false, false, .offen⟩ ⟨2026, 12, 13⟩ = Wertung.nein ∧
    aufnahme ⟨⟨2000, 1, 1⟩, false, true, [], true, false, .ja⟩ ⟨2026, 12, 13⟩ = Wertung.nein := by
  decide

/-- § 41 Abs 2: Mit 16 ohne Zustimmung nein, mit Zustimmung ja. -/
theorem aufnahme_minderjaehrig :
    aufnahme ⟨⟨2010, 6, 15⟩, false, true, [], false, false, .ja⟩ ⟨2026, 12, 13⟩ = Wertung.nein ∧
    aufnahme ⟨⟨2010, 6, 15⟩, false, true, [], false, true, .ja⟩ ⟨2026, 12, 13⟩ = Wertung.ja := by
  decide

/-- Beispiel (beide Seiten der Strafgrenzen, lit a): Vorsätzlich zu zwölf Monaten (genau ein Jahr) bedingt: nicht ausgeschlossen; zu zwölf Monaten und einem Tag: ausgeschlossen; sechs Monate unbedingt nicht, sechs Monate und ein Tag unbedingt ja;
    ein Katalogdelikt (lit b) schließt auch bei kurzer Strafe aus; fahrlässig und lange nicht. -/
theorem verurteilung_grenzen :
    Verurteilung.schliesstAus ⟨true, ⟨12, 0⟩, ⟨0, 0⟩, false⟩ = false ∧ Verurteilung.schliesstAus ⟨true, ⟨12, 1⟩, ⟨0, 0⟩, false⟩ = true ∧
    Verurteilung.schliesstAus ⟨true, ⟨6, 0⟩, ⟨6, 0⟩, false⟩ = false ∧ Verurteilung.schliesstAus ⟨true, ⟨6, 1⟩, ⟨6, 1⟩, false⟩ = true ∧
    Verurteilung.schliesstAus ⟨false, ⟨1, 0⟩, ⟨0, 0⟩, true⟩ = true ∧ Verurteilung.schliesstAus ⟨false, ⟨24, 0⟩, ⟨24, 0⟩, false⟩ = false := by
  decide

/-- Beispiel (Alter, beide Seiten): Geboren am 15. Juni 2010 ist man am 14. Juni 2026 noch nicht, am 15. Juni 2026 (16. Geburtstag) aktiv aufnahmefähig. -/
theorem aktivalter_grenzen :
    aktivalterErfuellt ⟨2010, 6, 15⟩ ⟨2026, 6, 14⟩ = false ∧ aktivalterErfuellt ⟨2010, 6, 15⟩ ⟨2026, 6, 15⟩ = true := by
  decide

/-- Beispiel (beide Seiten des Übertritts in den Reservestand, § 41 Abs 5): Geboren am 15. April 1956 ist eine sonst zulässige Aufnahme am 31. Mai 2026 `ja`, am 1. Juni 2026 `offen`; ohne Wohnsitz bleibt es auch dann `nein`. -/
theorem aufnahme_nach_reservealter :
    aufnahme ⟨⟨1956, 4, 15⟩, false, true, [], false, false, .ja⟩ ⟨2026, 5, 31⟩ = Wertung.ja ∧
    aufnahme ⟨⟨1956, 4, 15⟩, false, true, [], false, false, .ja⟩ ⟨2026, 6, 1⟩ = Wertung.offen ∧
    aufnahme ⟨⟨1956, 4, 15⟩, false, false, [], false, false, .ja⟩ ⟨2026, 6, 1⟩ = Wertung.nein := by
  decide

/-- § 24 Abs 1: Der Antrag auf Errichtung braucht mindestens zehn Personen, die die Voraussetzungen des § 41 Abs 3 erfüllen. -/
def antragsberechtigt (personenMitVoraussetzungen : Nat) : Bool := decide (10 ≤ personenMitVoraussetzungen)

/-- Beispiel (beide Seiten): Neun Personen genügen nicht, zehn schon. -/
theorem antrag_grenze : antragsberechtigt 9 = false ∧ antragsberechtigt 10 = true := by decide

/-! ## § 41 Abs 4, 5, 8 und 10: Jugend, Reservestand, Austritt, Strafregisterbescheinigung -/

/-- § 41 Abs 4 Satz 2: Spätester Tag des Übertritts aus der Feuerwehrjugend in den Aktivstand: der 1. Jänner des Jahres nach dem 16. Geburtstag. -/
def jugendUebertrittSpaetestens (geburt : Datum) : Datum := ⟨(Datum.geburtstag geburt 16).jahr + 1, 1, 1⟩

/-- § 41 Abs 8: „Der Austritt eines Feuerwehrmitglieds ist mit Ende jedes Monats möglich.“ **Lesart:** Der Austritt wirkt am letzten Tag des Monats der Erklärung. -/
def austrittWirksam (erklaerung : Datum) : Datum := monatsletzter erklaerung

/-- § 41 Abs 10: Die Strafregisterbescheinigung ist „nicht älter als drei Monate“. **Lesart:** Sie ist bis zum Tag, der drei Monate nach der Ausstellung liegt (einschließlich), aktuell. -/
def bescheinigungAktuell (ausgestellt stichtag : Datum) : Bool := Datum.le stichtag (Datum.plusMonate ausgestellt 3)

/-- Beispiele (Jugend, Grenzen beidseitig): Wer am 1. Jänner 2010 geboren ist, wird am 1. Jänner 2026 sechzehn und muss spätestens am 1. Jänner 2027 übertreten; wer am 31. Dezember 2010 geboren ist, wird am 31. Dezember 2026 sechzehn und
    muss spätestens am 1. Jänner 2027 übertreten. -/
theorem jugend_uebertritt_beispiele :
    jugendUebertrittSpaetestens ⟨2010, 1, 1⟩ = ⟨2027, 1, 1⟩ ∧ jugendUebertrittSpaetestens ⟨2010, 12, 31⟩ = ⟨2027, 1, 1⟩ := by
  decide

/-- Beispiele (Reservestand): Wer am 15. April 1956 geboren ist (70. Geburtstag am 15. April 2026), tritt am 31. Mai 2026 über; wer am 20. Dezember 1956 geboren ist, am 31. Jänner 2027. -/
theorem reserve_uebertritt_beispiele :
    reserveUebertritt ⟨1956, 4, 15⟩ = ⟨2026, 5, 31⟩ ∧ reserveUebertritt ⟨1956, 12, 20⟩ = ⟨2027, 1, 31⟩ := by
  unfold reserveUebertritt monatsletzter
  constructor <;> decide +kernel

/-- Beispiele (Austritt und Bescheinigung): Die Erklärung vom 10. Februar 2026 wirkt am 28. Februar 2026, die vom 10. Februar 2028 am 29. Februar 2028; eine am 15. November 2026 ausgestellte Bescheinigung ist am 15. Februar 2027 noch, am 16. Februar 2027 nicht
    mehr aktuell. -/
theorem austritt_bescheinigung_beispiele :
    austrittWirksam ⟨2026, 2, 10⟩ = ⟨2026, 2, 28⟩ ∧ austrittWirksam ⟨2028, 2, 10⟩ = ⟨2028, 2, 29⟩ ∧
    bescheinigungAktuell ⟨2026, 11, 15⟩ ⟨2027, 2, 15⟩ = true ∧ bescheinigungAktuell ⟨2026, 11, 15⟩ ⟨2027, 2, 16⟩ = false := by
  unfold austrittWirksam bescheinigungAktuell
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-! ## §§ 68 und 69: Wahltermine, Funktionsperiode, passives Wahlrecht -/

/-- Wahlebene nach § 68 Abs 2. -/
inductive Ebene where
  /-- Feuerwehrkommandanten und Stellvertreter (Ortsebene). -/
  | feuerwehr
  /-- Bezirks- und Abschnittsfeuerwehrkommandanten (und Stellvertreter). -/
  | bezirkAbschnitt
  /-- Landesfeuerwehrkommandant und Stellvertreter. -/
  | land
  deriving DecidableEq, Repr

/-- § 68 Abs 2: Das Wahlfenster: Anfang und Ende als (Monat, Tag): 1. Jänner bis 28. Februar; 1. März bis 30. April; 1. Mai bis 30. Juni. -/
def Ebene.fenster : Ebene → (Nat × Nat) × (Nat × Nat)
  | .feuerwehr => ((1, 1), (2, 28))
  | .bezirkAbschnitt => ((3, 1), (4, 30))
  | .land => ((5, 1), (6, 30))

/-- § 68 Abs 2: Liegt der Tag im Wahlfenster der Ebene (im Wahljahr)? **Lesart:** Ein Fensterende an einem freien Tag rückt nicht (Wahlzeitraum, an den die Periode anschließt, keine Verfahrensfrist einer Partei). -/
def Ebene.imFenster (e : Ebene) (d : Datum) : Bool :=
  let f := e.fenster
  decide (f.1.1 * 100 + f.1.2 ≤ d.monat * 100 + d.tag) && decide (d.monat * 100 + d.tag ≤ f.2.1 * 100 + f.2.2)

/-- § 68 Abs 1 Satz 2: Die Funktionsperiode beginnt mit dem Kalendertag nach dem letztmöglichen Wahltermin. -/
def Ebene.periodenbeginn (e : Ebene) (jahr : Nat) : Datum :=
  Datum.folgetag ⟨jahr, e.fenster.2.1, e.fenster.2.2⟩

/-- § 68 Abs 1 Satz 1 und § 89 Abs 4: Dauer der Periode in Jahren nach einer Wahl im `jahr`: sechs, nach den erstmaligen Wahlen 2022 (Bezirks- und Landesebene) fünf. -/
def Ebene.periodendauer (e : Ebene) (jahr : Nat) : Nat := if jahr = 2022 ∧ e ≠ .feuerwehr then 5 else 6

/-- § 68 Abs 1 Satz 1, **Lesart A**: letzter Tag ist der Tag vor dem Jahrestag des Beginns nach der Periodendauer (Klemmregel für den 29. Februar). -/
def Ebene.periodenende (e : Ebene) (jahr : Nat) : Datum :=
  Datum.vortag (Datum.plusJahre (e.periodenbeginn jahr) (e.periodendauer jahr))

/-- § 68 Abs 1, **Lesart B**: Die Periode reicht bis zum Tag vor dem Beginn der nächsten Periode, die nach der Wahl eine Periodendauer später nach Satz 2 beginnt. -/
def Ebene.periodenendeBisNaechsterBeginn (e : Ebene) (jahr : Nat) : Datum :=
  Datum.vortag (e.periodenbeginn (jahr + e.periodendauer jahr))

/-- Beispiel (beide Seiten der Fenstergrenzen): Für die Ortsebene ist der 28. Februar 2027 noch, der 1. März 2027 nicht mehr im Fenster; der 31. Dezember davor nicht, der 1. Jänner drin; in einem Schaltjahr (außerhalb des Zyklus) läge der 29. Februar außerhalb. -/
theorem wahltermin_fenster :
    Ebene.imFenster .feuerwehr ⟨2027, 2, 28⟩ = true ∧ Ebene.imFenster .feuerwehr ⟨2027, 3, 1⟩ = false ∧
    Ebene.imFenster .feuerwehr ⟨2026, 12, 31⟩ = false ∧ Ebene.imFenster .feuerwehr ⟨2027, 1, 1⟩ = true ∧
    Ebene.imFenster .feuerwehr ⟨2028, 2, 29⟩ = false ∧ Ebene.imFenster .bezirkAbschnitt ⟨2027, 4, 30⟩ = true ∧
    Ebene.imFenster .bezirkAbschnitt ⟨2027, 5, 1⟩ = false ∧ Ebene.imFenster .land ⟨2027, 5, 1⟩ = true ∧ Ebene.imFenster .land ⟨2027, 6, 30⟩ = true ∧
    Ebene.imFenster .land ⟨2027, 7, 1⟩ = false := by
  decide

/-- Kein Jahr des regelmäßigen Zyklus der Ortsebene (2021 und dann alle sechs Jahre) ist ein Schaltjahr. -/
theorem kein_regelwahljahr_schaltjahr (k : Nat) : Datum.schaltjahr (2021 + 6 * k) = false := by
  have h4 : (2021 + 6 * k) % 4 ≠ 0 := by omega
  have h400 : (2021 + 6 * k) % 400 ≠ 0 := by omega
  simp [Datum.schaltjahr, h4, h400]

example := kein_regelwahljahr_schaltjahr 1

/-- § 89 Abs 4: Nach den erstmaligen Wahlen 2022 dauert die Periode der Bezirks- und Landesebene fünf Jahre und endet so, dass 2027 wieder gewählt wird; auf Ortsebene (Wahl 2021) dauert sie sechs. -/
theorem erste_periode_fuenf_jahre :
    Ebene.periodendauer .bezirkAbschnitt 2022 = 5 ∧ Ebene.periodendauer .land 2022 = 5 ∧ Ebene.periodendauer .feuerwehr 2021 = 6 ∧
    Ebene.periodenende .land 2022 = ⟨2027, 6, 30⟩ ∧ Ebene.periodenende .bezirkAbschnitt 2022 = ⟨2027, 4, 30⟩ ∧ Ebene.periodenende .feuerwehr 2021 = ⟨2027, 2, 28⟩ := by
  unfold Ebene.periodenende Ebene.periodenbeginn Ebene.fenster Ebene.periodendauer
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Beispiele (Funktionsperiode): Nach der Wahl 2027 beginnt die Periode der Ortsebene am 1. März 2027, der Landesebene am 1. Juli 2027; nach einer Wahl im Schaltjahr 2028 (außerhalb des Zyklus) begänne sie am 29. Februar 2028. -/
theorem periodenbeginn_beispiele :
    Ebene.periodenbeginn .feuerwehr 2027 = ⟨2027, 3, 1⟩ ∧ Ebene.periodenbeginn .feuerwehr 2028 = ⟨2028, 2, 29⟩ ∧
    Ebene.periodenbeginn .land 2027 = ⟨2027, 7, 1⟩ := by
  unfold Ebene.periodenbeginn Ebene.fenster
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

/-- Die zwei Lesarten trennen sich nur außerhalb des Zyklus: Nach einer Wahl der Ortsebene 2026 endet die Periode nach Lesart A am 29. Februar 2032, nach Lesart B am 28. Februar 2032; nach einer Wahl 2028 nach A am 27. Februar 2034, nach B am 28. Februar 2034. -/
theorem periodenende_lesarten :
    Ebene.periodenende .feuerwehr 2026 = ⟨2032, 2, 29⟩ ∧ Ebene.periodenendeBisNaechsterBeginn .feuerwehr 2026 = ⟨2032, 2, 28⟩ ∧
    Ebene.periodenende .feuerwehr 2028 = ⟨2034, 2, 27⟩ ∧ Ebene.periodenendeBisNaechsterBeginn .feuerwehr 2028 = ⟨2034, 2, 28⟩ := by
  unfold Ebene.periodenende Ebene.periodenendeBisNaechsterBeginn Ebene.periodenbeginn Ebene.fenster Ebene.periodendauer
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Für die Wahlen 2027 und 2033 (regelmäßiger Zyklus) stimmen die zwei Lesarten auf allen Ebenen überein (nur diese zwei Jahre geprüft). -/
theorem periodenende_regelzyklus :
    ∀ e : Ebene, e.periodenende 2027 = e.periodenendeBisNaechsterBeginn 2027 ∧ e.periodenende 2033 = e.periodenendeBisNaechsterBeginn 2033 := by
  intro e
  cases e <;> unfold Ebene.periodenende Ebene.periodenendeBisNaechsterBeginn Ebene.periodenbeginn Ebene.fenster Ebene.periodendauer <;>
    refine ⟨?_, ?_⟩ <;> decide +kernel

example := periodenende_regelzyklus .land

/-- Kandidatin oder Kandidat für die Funktion einer Feuerwehrkommandantin oder eines Feuerwehrkommandanten (§ 69 Abs 1). -/
structure Kandidat where
  /-- Im aktiven Dienst (Z 1). -/
  aktiv : Bool
  /-- Volle Jahre aktiver Dienstzeit in einer Feuerwehr (Z 2). -/
  dienstjahre : Nat
  /-- Neugründung der Feuerwehr (Ausnahme von Z 2). -/
  neugruendung : Bool
  /-- Wahlausschließungsgrund nach § 21 LTWO 1995 liegt vor (Z 3). -/
  wahlausschluss : Bool
  /-- Gültiger Wahlvorschlag (Z 4). -/
  wahlvorschlag : Bool
  /-- Die vorgeschriebene Ausbildung ist abgeschlossen (Z 5). -/
  ausbildungAbgeschlossen : Bool
  /-- Es ist die erste Wahl (die Ausbildung kann „binnen zwei Jahren nach der ersten Wahl“ nachgeholt werden; **Lesart**: nur bei der ersten Wahl). -/
  ersteWahl : Bool
  deriving DecidableEq, Repr

/-- § 69 Abs 1: Hat die Kandidatin oder der Kandidat das passive Wahlrecht? Z 1 bis 5. -/
def Kandidat.passivWahlberechtigt (k : Kandidat) : Bool :=
  k.aktiv && (decide (3 ≤ k.dienstjahre) || k.neugruendung) && !k.wahlausschluss && k.wahlvorschlag &&
    (k.ausbildungAbgeschlossen || k.ersteWahl)

/-- § 69 Abs 1 Z 5: Letzter Tag der Nachholung der Ausbildung: zwei Jahre nach der ersten Wahl. Eine Verschiebung an freien Tagen ist nicht angesetzt (**Lesart**). -/
def nachholungSpaetestens (ersteWahl : Datum) : Datum := Datum.plusJahre ersteWahl 2

/-- Beispiel (alle Ausgänge): Mit drei Dienstjahren, gültigem Vorschlag und abgeschlossener Ausbildung: ja; mit zwei Dienstjahren nein, außer bei Neugründung; ohne Ausbildung nur bei der ersten Wahl. -/
theorem passiv_beispiele :
    Kandidat.passivWahlberechtigt ⟨true, 3, false, false, true, true, false⟩ = true ∧
    Kandidat.passivWahlberechtigt ⟨true, 2, false, false, true, true, false⟩ = false ∧
    Kandidat.passivWahlberechtigt ⟨true, 2, true, false, true, true, false⟩ = true ∧
    Kandidat.passivWahlberechtigt ⟨true, 3, false, false, true, false, false⟩ = false ∧
    Kandidat.passivWahlberechtigt ⟨true, 3, false, false, true, false, true⟩ = true := by
  decide

/-- Beispiel: Wer am 20. Februar 2026 erstmals gewählt wird, hat die Ausbildung bis zum 20. Februar 2028 nachzuholen. -/
theorem nachholung_beispiel : nachholungSpaetestens ⟨2026, 2, 20⟩ = ⟨2028, 2, 20⟩ := by
  unfold nachholungSpaetestens
  decide +kernel

end AustrianLawLean.BgldFwG.Mitglieder
