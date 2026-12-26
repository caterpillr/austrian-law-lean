import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ArbVG.Betriebsrat

/-!
# Betriebsratswahl und Tätigkeitsdauer: Wahlrecht, Wahlvorschläge, Ende (§§ 52, 53, 55, 61, 62 ArbVG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026 (BRWO 1974: 16. Dezember 2026). Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 52 (`NOR40229115`),
§ 53 (`NOR40123091`), § 55 (`NOR40123092`), § 61 (`NOR40188837`), § 62 (`NOR12097030`).

Dazu die Betriebsrats-Wahlordnung 1974 (BRWO 1974), Gesetzesnummer 10008330: § 20 (`NOR40234303`).

Zitate:
* **§ 52 Abs 1 ArbVG:** „Wahlberechtigt sind alle Arbeitnehmer ohne Unterschied der Staatsbürgerschaft, die am Tage der
  Betriebsversammlung zur Wahl des Wahlvorstandes das 16. Lebensjahr vollendet haben und an diesem Tag und am Tag der Wahl im Rahmen des
  Betriebes beschäftigt sind.“
* **§ 53 Abs 1 ArbVG:** „Wählbar sind alle Arbeitnehmer, die 1. am Tag der Ausschreibung der Wahl das 18. Lebensjahr vollendet haben und
  2. seit mindestens sechs Monaten im Rahmen des Betriebes oder des Unternehmens, dem der Betrieb angehört, beschäftigt sind.“
* **§ 53 Abs 3 ArbVG:** „Nicht wählbar sind: 1. Der Ehegatte oder eingetragene Partner des Betriebsinhabers und Personen, die mit dem
  Betriebsinhaber bis zum zweiten Grad verwandt oder verschwägert sind oder zu ihm im Verhältnis von Wahl- oder Pflegekind, Wahl- oder
  Pflegeeltern sowie Mündel oder Vormund stehen; 2. in Betrieben einer juristischen Person die Ehegatten oder eingetragenen Partner von
  Mitgliedern des Organs, das zur gesetzlichen Vertretung der juristischen Person berufen ist, sowie Personen, die mit Mitgliedern eines
  solchen Vertretungsorgans im ersten Grad verwandt oder verschwägert sind; 3. Heimarbeiter.“
* **§ 53 Abs 5 und 6 ArbVG:** „In neuerrichteten Betrieben und in Saisonbetrieben sind auch Arbeitnehmer wählbar, die noch nicht sechs
  Monate im Betrieb oder Unternehmen beschäftigt sind.“ und „Als Saisonbetriebe gelten Betriebe, die ihrer Art nach nur zu bestimmten
  Jahreszeiten arbeiten oder die regelmäßig zu gewissen Zeiten des Jahres erheblich verstärkt arbeiten.“
* **§ 55 Abs 4 ArbVG** (Auszug): „Die Wahlvorschläge sind schriftlich beim Wahlvorstand einzubringen. Sie sind in Betrieben
  (Arbeitnehmergruppen) mit weniger als 101 Arbeitnehmern nur dann gültig eingebracht, wenn sie von mindestens doppelt so vielen
  wahlberechtigten Arbeitnehmern durch Unterschrift unterstützt werden, wie Betriebsratsmitglieder zu wählen sind. In Betrieben
  (Arbeitnehmergruppen) ab 101 Arbeitnehmern ist für je weitere 100 Arbeitnehmer, in Betrieben (Arbeitnehmergruppen) ab 1001 Arbeitnehmern
  für je weitere 400 Arbeitnehmer je eine weitere Unterschrift erforderlich. Unterschriften von Wahlwerbern werden auf die erforderliche
  Zahl von Unterstützungsunterschriften nur bis zur Hälfte dieser Zahl angerechnet. Ist diese Hälftezahl keine ganze Zahl, so ist die
  nächstniedrigere ganze Zahl heranzuziehen.“
* **§ 20 Abs 2 BRWO 1974:** „Der Wahlvorschlag muß in Betrieben mit weniger als 101 Arbeitnehmern von mindestens doppelt so vielen
  wahlberechtigten Arbeitnehmern unterschrieben sein, wie Betriebsratsmitglieder zu wählen sind. In Betrieben ab 101 Arbeitnehmern ist
  für je weitere 100 Arbeitnehmer, in Betrieben ab 1001 Arbeitnehmern für je weitere 400 Arbeitnehmer eine weitere Unterschrift
  erforderlich. Bruchteile von 100 und 400 werden für voll gerechnet. Unterschriften von Wahlwerbern werden nur bis zur Hälfte der Zahl
  der erforderlichen Unterstützungsunterschriften angerechnet. Ist diese Hälftezahl keine ganze Zahl, so werden Unterschriften von
  Wahlwerbern bis zur nächstniedrigeren ganzen Zahl angerechnet.“
* **§ 61 Abs 1 ArbVG:** „Die Tätigkeitsdauer des Betriebsrates beträgt fünf Jahre. Sie beginnt mit dem Tage der Konstituierung oder mit
  Ablauf der Tätigkeitsdauer des früheren Betriebsrates, wenn die Konstituierung vor diesem Zeitpunkt erfolgte.“
* **§ 62 ArbVG:** „Vor Ablauf des im § 61 Abs. 1 bezeichneten Zeitraumes endet die Tätigkeitsdauer des Betriebsrates, wenn 1. der Betrieb
  dauernd eingestellt wird; 2. der Betriebsrat dauernd funktionsunfähig wird, insbesondere wenn die Zahl der Mitglieder unter die Hälfte
  der im § 50 Abs. 1 festgesetzten Mitgliederzahl sinkt; 3. die Betriebs(Gruppen)versammlung die Enthebung des Betriebsrates beschließt;
  4. der Betriebsrat seinen Rücktritt beschließt; 5. das Gericht die Wahl für ungültig erklärt; 6. das Gericht die Gleichstellung der
  Arbeitsstätte gemäß § 35 Abs. 2 für beendet erklärt; 7. der Betriebsrat im Hinblick auf die durch ein erstes Urteil eines Gerichtes erster
  Instanz ausgesprochene Ungültigkeitserklärung der Wahl des zuvor gewählten Betriebsrates gewählt, die erhobene Anfechtungsklage
  schließlich aber rechtskräftig abgewiesen worden ist und die Tätigkeitsdauer des zuvor gewählten Betriebsrates noch nicht gemäß § 61
  Abs. 1 beendet ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (10. 12. 2026): OGH-Rechtssätze zu §§ 50, 62 und 120 ArbVG (Justiz).

* **OGH RS0120847** (ECLI:AT:OGH0002:2006:RS0120847, zuletzt 2024-03-18): »§ 62 ArbVG zählt die Endigungsgründe der Tätigkeitsdauer des
  Betriebsrates taxativ auf. Das im Gesetz nicht genannte Herabsinken der Anzahl der Arbeitnehmer unter fünf Personen bewirkt daher nicht
  die Beendigung der Tätigkeitsdauer des Betriebsrates.« Im Modell: `taetigkeitEndet` hängt nicht von der Zahl der Arbeitnehmer ab.
* **OGH RS0050976** (ECLI:AT:OGH0002:1994:RS0050976; im RIS zu § 50 Abs 1 und § 68 Abs 1 ArbVG, nicht zu § 62): »Scheidet bei einem Betriebsrat mit nur zwei Mitgliedern ein Mitglied aus, wird der
  Betriebsrat funktionsunfähig.« Im Modell: `funktionsunfaehigkeitsIndiz` (die Anwendung auf § 62 Z 2 ist eine **Lesart**, siehe Spannungen).

## Spannungen

### Ein Betriebsrat mit zwei Mitgliedern ist mit einem verbleibenden Mitglied funktionsunfähig, obwohl dieses die Hälfte ist
**Art:** Höchstgericht

**Wortlaut:** § 62 Z 2 ArbVG nennt als Fall dauernder Funktionsunfähigkeit, dass „die Zahl der Mitglieder unter die Hälfte der im § 50
Abs. 1 festgesetzten Mitgliederzahl sinkt“ (`NOR12097030`). Bei zwei Mitgliedern ist die Hälfte eins; ein verbleibendes Mitglied sinkt nicht
„unter“ die Hälfte.

**Rechtsprechung:** OGH, RS0050976: „Scheidet bei einem Betriebsrat mit nur zwei Mitgliedern ein Mitglied aus, wird der Betriebsrat
funktionsunfähig.“ Der Rechtssatz steht im RIS bei § 50 Abs 1 und § 68 Abs 1 ArbVG, nicht bei § 62, und sagt „funktionsunfähig“, nicht „dauernd funktionsunfähig“.

**Modell:** `funktionsunfaehigkeitsIndiz` gibt `ja` bei weniger als der Hälfte und, nach dem Rechtssatz, bei einem verbleibenden Mitglied von
zwei; sonst `offen`, nie `nein`, weil „insbesondere“ die Aufzählung nicht abschließt. **Lesart:** Dass der Rechtssatz (Funktionsunfähigkeit) auch das „dauernd funktionsunfähig“ des § 62 Z 2 trifft, ist eine
Anwendung des Modells, kein gelesener Rechtssatz zu § 62; sie steht in `zwei_mitglieder_eines_weg`. ‚verbleibend‘ ist die Zahl der Mitglieder, die dem Betriebsrat noch angehören (nach einem etwaigen Nachrücken
von Ersatzmitgliedern, § 65, siehe `ArbVG.Fortdauer62b`).

## Befunde

* **Wahlberechtigt ab 16, wählbar ab 18 (`aktivWahlberechtigt_grenzen`, `wahlbar_grenzen_alter`):** Am Tag der Betriebsversammlung zur Wahl des
  Wahlvorstandes 16 Jahre vollendet, am Tag der Ausschreibung 18 Jahre vollendet.
* **Sechs Monate Beschäftigung (`wahlbar_sechs_monate`):** Wer weniger als sechs Monate beschäftigt ist, ist nicht wählbar, außer im
  neuerrichteten Betrieb oder Saisonbetrieb (Abs 5); ob ein Betrieb neuerrichtet oder Saisonbetrieb ist, ist eine Wertung ohne Voreinstellung
  (`wahlbar_neuer_betrieb_offen`).
* **Nicht wählbar (`wahlbar_nahe_angehoerige`):** Nahe Angehörige des Betriebsinhabers oder der Organmitglieder und Heimarbeiter (Abs 3).
* **Unterstützungsunterschriften (`unterschriften_grenzen`, `unterschriften_ab_51_gleich_vier_plus_mitglieder`, `wahlvorschlag_wahlwerber_haelfte`, `wahlvorschlag_wahlwerber_ungerade`):** In Betrieben mit weniger als 101
  Arbeitnehmern doppelt so viele Unterschriften wie Betriebsratsmitglieder; ab 101 Arbeitnehmern je eine weitere Unterschrift für je weitere
  100 (ab 1001 für je weitere 400) Arbeitnehmer, wobei § 20 Abs 2 Satz 3 BRWO 1974 Bruchteile von 100 und 400 für voll rechnet. Ab 51
  Arbeitnehmern sind es stets genau `4 + mitgliederzahl n` Unterschriften. Wahlwerber werden nur bis zur (abgerundeten) Hälfte angerechnet;
  die Abrundung greift erstmals ab 101 Arbeitnehmern (9 Unterschriften → höchstens 4 Wahlwerber).
* **Tätigkeitsdauer fünf Jahre (`taetigkeitsdauer_jahre`)** und **Beendigungsgründe taxativ (`arbeitnehmerzahl_unter_fuenf_beendet_nicht`):** Sinkt die
  Zahl der Arbeitnehmer unter fünf, endet die Tätigkeitsdauer deshalb nicht (RS0120847).

**Annahmen:** Alter, Beschäftigung und Mitgliederzahlen sind Tatsachen des Sachverhalts. **Lesart:** „Seit mindestens sechs Monaten“ (§ 53 Abs 1 Z 2) wird bis zum Tag der Ausschreibung der Wahl gerechnet (Z 2 nennt keinen Stichtag, Z 1 nennt
den Tag der Ausschreibung; ein Rechtssatz zum Stichtag der Z 2 wurde nicht gefunden) und mit der Monatsregel des § 32 Abs 2 AVG (gleich der des § 902 Abs 2 ABGB): Beginnt die Beschäftigung am 15. Jänner, ist sie am 15. Juli
seit sechs Monaten erfüllt, am 14. Juli noch nicht (Annahme; § 169 ArbVG verweist für „Fristen“ auf die §§ 32 und 33 AVG, ob ein Beschäftigungszeitraum eine Frist ist, ist nicht durch gelesene Rechtsprechung belegt;
§ 33 Abs 2 AVG wird nicht angewandt, weil ein Zeitraum der Beschäftigung kein Fristende ist, das auf einen freien Tag fällt). Fehlt der Monatstag im Zielmonat, gilt der letzte Tag des Monats
(`Grundlagen.Datum`, Klemmregel). Die Mitgliederzahlen kommen aus `ArbVG.Betriebsrat`.

## Nicht modelliert

* Nicht in diesem Modul: Wahlverfahren (§§ 54, 56 bis 58, `ArbVG.Wahlverfahren51`), Anfechtung und Nichtigkeit (§§ 59, 60,
  `ArbVG.Wahlanfechtung59`), Mitgliedschaft und Ersatzmitglieder (§§ 64, 65, `ArbVG.Fortdauer62b`).
* Gruppenzugehörigkeit bei getrennten Betriebsräten (§ 52 Abs 2), Zusammensetzung nach § 53 Abs 4, Wahlvorstand und Beginn und Weiterführung der
  Tätigkeit stehen in `ArbVG.Wahlvorbereitung55`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 52, 53, 55, 61, 62 ArbVG; § 20 Abs 2 BRWO 1974 | `aktivWahlberechtigt_grenzen`, `wahlbar_sechs_monate`, `wahlbar_sechs_monate_klemmregel`, `unterschriften_grenzen`, `unterschriften_ab_51_gleich_vier_plus_mitglieder`, `funktionsunfaehigkeitsIndiz_nie_nein`

namespace AustrianLawLean.ArbVG.Wahlrecht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Betriebsrat

/-- Wähler: Alter am Tag der Betriebsversammlung zur Wahl des Wahlvorstandes, Beschäftigung an diesem Tag und am Wahltag, Arbeitnehmereigenschaft. -/
structure Waehler where
  alterAmStichtag : Nat
  beschaeftigtAmStichtag : Bool
  beschaeftigtAmWahltag : Bool
  arbeitnehmer : Wertung
  deriving DecidableEq, Repr

/-- **Aktives Wahlrecht (§ 52 Abs 1 ArbVG):** Arbeitnehmer mit vollendetem 16. Lebensjahr, die am Stichtag und am Wahltag beschäftigt sind.
@key p52/abs1 -/
def aktivWahlberechtigt (w : Waehler) : Wertung :=
  und (ofBool (16 ≤ w.alterAmStichtag && w.beschaeftigtAmStichtag && w.beschaeftigtAmWahltag)) w.arbeitnehmer

/-- Kandidat für den Betriebsrat. -/
structure Kandidat where
  /-- Alter am Tag der Ausschreibung der Wahl. -/
  alterAmTagDerAusschreibung : Nat
  /-- Beginn der Beschäftigung im Betrieb oder Unternehmen. -/
  beschaeftigtSeit : Datum
  /-- Tag der Ausschreibung der Wahl. -/
  ausschreibung : Datum
  /-- Arbeitnehmer im Sinn des § 36. -/
  arbeitnehmer : Wertung
  /-- Vorstandsmitglied oder Angestellter einer zuständigen freiwilligen Berufsvereinigung der Arbeitnehmer, und mindestens vier Betriebsratsmitglieder
  sind zu wählen (Abs 4 Satz 1). -/
  funktionaerNachAbs4 : Wertung
  /-- Ehegatte, eingetragener Partner oder Verwandter bis zum zweiten Grad des Betriebsinhabers u. a. (Abs 3 Z 1). -/
  angehoerigerDesBetriebsinhabers : Bool
  /-- Ehegatte oder Verwandter ersten Grades eines Organmitglieds der juristischen Person (Abs 3 Z 2). -/
  angehoerigerEinesOrganmitglieds : Bool
  /-- Heimarbeiter (Abs 3 Z 3). -/
  heimarbeiter : Bool
  /-- Neuerrichteter Betrieb oder Saisonbetrieb (Abs 5 und 6): eine Wertung. -/
  neuerrichtetOderSaisonbetrieb : Wertung

/-- Beschäftigt seit mindestens sechs Monaten (§ 53 Abs 1 Z 2), gerechnet bis zum Tag der Ausschreibung (**Lesart**, die Ziffer nennt keinen Stichtag) mit der Monatsregel des § 32 Abs 2 AVG, gleich § 902 Abs 2 ABGB (der Tag, der nach der Zahl dem
Tag des Beginns entspricht; fehlt er im Zielmonat, der letzte Tag des Monats). -/
def sechsMonateBeschaeftigt (k : Kandidat) : Bool := (k.beschaeftigtSeit.plusMonate 6).le k.ausschreibung

/-- **Passives Wahlrecht (§ 53 Abs 1, 3, 4 und 5 ArbVG):** mindestens 18 Jahre am Tag der Ausschreibung, kein Ausschlussgrund nach Abs 3, und entweder
Arbeitnehmer, seit sechs Monaten beschäftigt oder in einem neuerrichteten oder Saisonbetrieb, oder Funktionär nach Abs 4 Satz 1. Lesart: Das Alter des
Abs 1 Z 1 gilt auch für Funktionäre. Höchstzahl und Doppelmitgliedschaft (Abs 4 Satz 2 und 3): `Wahlvorbereitung55.externeZulaessig`.
Die Arbeitnehmergruppe ist kein Kriterium (Abs 2).
@key p53/abs1/satz1
@key p53/abs1/z1
@key p53/abs1/z2
@key p53/abs2
@key p53/abs3/satz1
@key p53/abs3/z1
@key p53/abs3/z2
@key p53/abs3/z3
@key p53/abs4/satz1
@key p53/abs5 -/
def wahlbar (k : Kandidat) : Wertung :=
  und (ofBool (18 ≤ k.alterAmTagDerAusschreibung && !k.angehoerigerDesBetriebsinhabers && !k.angehoerigerEinesOrganmitglieds && !k.heimarbeiter))
    (oder k.funktionaerNachAbs4 (und k.arbeitnehmer (oder (ofBool (sechsMonateBeschaeftigt k)) k.neuerrichtetOderSaisonbetrieb)))

/-- Wahlvorschläge: Zahl der nötigen Unterstützungsunterschriften (§ 55 Abs 4 ArbVG iVm § 20 Abs 2 BRWO 1974).
    Unter 5 Arbeitnehmern kein Betriebsrat (`none`); bis 100 Arbeitnehmer doppelt so viele wie Betriebsratsmitglieder;
    ab 101 für je weitere 100 (ab 1001 für je weitere 400) je eine weitere Unterschrift, Bruchteile von 100 und 400 für voll
    gerechnet (§ 20 Abs 2 Satz 3 BRWO 1974). Lesart: Die weiteren Unterschriften kommen zu den 8 Unterschriften bei 100 Arbeitnehmern
    hinzu (der Wortlaut sagt das nicht ausdrücklich; so rechnet auch die Praxis, z. B. 9 Unterschriften bei 101 bis 200 Arbeitnehmern).
@key p55/abs4/satz2
@key p55/abs4/satz3 -/
def unterschriftenNoetig (arbeitnehmer : Nat) : Option Nat :=
  if arbeitnehmer < 5 then none
  else if arbeitnehmer < 101 then some (2 * mitgliederzahl arbeitnehmer)
  else if arbeitnehmer ≤ 1000 then some (8 + (arbeitnehmer - 1) / 100)
  else some (17 + (arbeitnehmer - 601) / 400)

/-- **Gültig eingebracht (§ 55 Abs 4 ArbVG, § 20 Abs 2 BRWO 1974):** Unterschriften anderer wahlberechtigter Arbeitnehmer plus
    Wahlwerber-Unterschriften, diese nur bis zur (abgerundeten) Hälfte der nötigen Zahl. `none` heißt: unter 5 Arbeitnehmern
    (kein Betriebsrat).
@key p55/abs4/satz4
@key p55/abs4/satz5 -/
def wahlvorschlagGueltig (arbeitnehmer unterstuetzer wahlwerberUnterschriften : Nat) : Option Bool :=
  match unterschriftenNoetig arbeitnehmer with
  | none => none
  | some n => some (n ≤ unterstuetzer + min wahlwerberUnterschriften (n / 2))

/-- Tätigkeitsdauer des Betriebsrats in Jahren (§ 61 Abs 1). -/
def taetigkeitsdauerJahre : Nat := 5

/-- Beendigungsgründe des § 62 Z 1 bis 7 (jeweils eine Wertung, ohne Voreinstellung). -/
structure Beendigungsgruende where
  betriebEingestellt : Wertung
  funktionsunfaehig : Wertung
  enthoben : Wertung
  ruecktritt : Wertung
  wahlFuerUngueltig : Wertung
  gleichstellungBeendet : Wertung
  nachAbweisungDerAnfechtung : Wertung

/-- Beendet ein Grund des § 62 die Tätigkeitsdauer? `ja`, wenn einer zutrifft; `nein`, wenn alle verneint sind; sonst `offen`.
@key p62/t1/satz1
@key p62/z1
@key p62/z2
@key p62/z3
@key p62/z4
@key p62/z5
@key p62/z6
@key p62/z7 -/
def endetVorzeitig (g : Beendigungsgruende) : Wertung :=
  oder g.betriebEingestellt (oder g.funktionsunfaehig (oder g.enthoben (oder g.ruecktritt
    (oder g.wahlFuerUngueltig (oder g.gleichstellungBeendet g.nachAbweisungDerAnfechtung)))))

/-- Stand für die Frage, ob die Tätigkeitsdauer endet: Zahl der Arbeitnehmer und Beendigungsgründe. -/
structure BrBestand where
  arbeitnehmer : Nat
  gruende : Beendigungsgruende

/-- **Endet die Tätigkeitsdauer vorzeitig (§ 62 ArbVG)?** Die Zahl der Arbeitnehmer spielt keine Rolle (OGH RS0120847, taxative Aufzählung). -/
def taetigkeitEndet (b : BrBestand) : Wertung := endetVorzeitig b.gruende

/-- Indiz für dauernde Funktionsunfähigkeit (§ 62 Z 2): `ja`, wenn die Zahl der Mitglieder unter die Hälfte der Sollzahl sinkt (Wortlaut) oder bei zwei
Sollmitgliedern eines ausscheidet (RS0050976, auf § 62 Z 2 angewandt: **Lesart**); sonst `offen`, nie `nein`. `verbleibend`: Zahl der Mitglieder nach einem etwaigen Nachrücken (§ 65, `ArbVG.Fortdauer62b`). -/
def funktionsunfaehigkeitsIndiz (soll verbleibend : Nat) : Wertung :=
  if 2 * verbleibend < soll || (soll == 2 && verbleibend < 2) then ja else offen

/-- **Satz (aktives Wahlrecht, Grenzen beidseitig, § 52 Abs 1):** mit 15 nicht, mit 16 ja; wer am Wahltag nicht mehr beschäftigt ist, nicht. -/
theorem aktivWahlberechtigt_grenzen :
    aktivWahlberechtigt { alterAmStichtag := 15, beschaeftigtAmStichtag := true, beschaeftigtAmWahltag := true, arbeitnehmer := ja } = nein ∧
    aktivWahlberechtigt { alterAmStichtag := 16, beschaeftigtAmStichtag := true, beschaeftigtAmWahltag := true, arbeitnehmer := ja } = ja ∧
    aktivWahlberechtigt { alterAmStichtag := 40, beschaeftigtAmStichtag := true, beschaeftigtAmWahltag := false, arbeitnehmer := ja } = nein := by
  decide

/-- Gewöhnlicher Kandidat im Beispiel: 30 Jahre, seit 1. Jänner 2026 beschäftigt, Ausschreibung am 1. Juli 2026, kein Ausschlussgrund; ob
der Betrieb neuerrichtet ist oder saisonal arbeitet, ist nicht entschieden (`nein` gesetzt, nur für Beispiele). -/
def beispielKandidat : Kandidat :=
  { alterAmTagDerAusschreibung := 30, beschaeftigtSeit := ⟨2026, 1, 1⟩, ausschreibung := ⟨2026, 7, 1⟩, arbeitnehmer := ja,
    angehoerigerDesBetriebsinhabers := false, angehoerigerEinesOrganmitglieds := false, heimarbeiter := false,
    neuerrichtetOderSaisonbetrieb := nein, funktionaerNachAbs4 := nein }

/-- **Satz (wählbar, Alter, Grenzen beidseitig, § 53 Abs 1 Z 1):** mit 17 nicht, mit 18 ja. -/
theorem wahlbar_grenzen_alter :
    wahlbar { beispielKandidat with alterAmTagDerAusschreibung := 17 } = nein ∧
    wahlbar { beispielKandidat with alterAmTagDerAusschreibung := 18 } = ja ∧
    wahlbar { beispielKandidat with arbeitnehmer := nein, funktionaerNachAbs4 := ja } = ja ∧
    wahlbar { beispielKandidat with arbeitnehmer := nein, funktionaerNachAbs4 := offen } = offen ∧
    wahlbar { beispielKandidat with arbeitnehmer := nein, funktionaerNachAbs4 := ja, heimarbeiter := true } = nein := by
  decide

/-- **Satz (sechs Monate, Grenzen beidseitig, § 53 Abs 1 Z 2):** Beschäftigung ab 15. Jänner: am 14. Juli noch nicht, am 15. Juli wählbar;
im neuerrichteten oder Saisonbetrieb (Abs 5) auch davor. -/
theorem wahlbar_sechs_monate :
    wahlbar { beispielKandidat with beschaeftigtSeit := ⟨2026, 1, 15⟩, ausschreibung := ⟨2026, 7, 14⟩ } = nein ∧
    wahlbar { beispielKandidat with beschaeftigtSeit := ⟨2026, 1, 15⟩, ausschreibung := ⟨2026, 7, 15⟩ } = ja ∧
    wahlbar { beispielKandidat with beschaeftigtSeit := ⟨2026, 1, 15⟩, ausschreibung := ⟨2026, 7, 14⟩, neuerrichtetOderSaisonbetrieb := ja } = ja := by
  decide

/-- **Satz (Klemmregel):** Beginnt die Beschäftigung am 31. August, ist sie am 28. Februar des Folgejahres seit sechs Monaten erfüllt (Tag fehlt
im Zielmonat), am 27. Februar noch nicht. -/
theorem wahlbar_sechs_monate_klemmregel :
    sechsMonateBeschaeftigt { beispielKandidat with beschaeftigtSeit := ⟨2026, 8, 31⟩, ausschreibung := ⟨2027, 2, 28⟩ } = true ∧
    sechsMonateBeschaeftigt { beispielKandidat with beschaeftigtSeit := ⟨2026, 8, 31⟩, ausschreibung := ⟨2027, 2, 27⟩ } = false := by
  decide

/-- **Satz (neuerrichtet oder saisonal offen):** Ist offen, ob der Betrieb saisonal arbeitet, und fehlen sechs Monate, ist die Wählbarkeit offen. -/
theorem wahlbar_neuer_betrieb_offen :
    wahlbar { beispielKandidat with beschaeftigtSeit := ⟨2026, 6, 1⟩, neuerrichtetOderSaisonbetrieb := offen } = offen := by
  decide

/-- **Satz (nicht wählbar, § 53 Abs 3):** Angehörige des Betriebsinhabers oder eines Organmitglieds und Heimarbeiter sind nicht wählbar. -/
theorem wahlbar_nahe_angehoerige :
    wahlbar { beispielKandidat with angehoerigerDesBetriebsinhabers := true } = nein ∧
    wahlbar { beispielKandidat with angehoerigerEinesOrganmitglieds := true } = nein ∧
    wahlbar { beispielKandidat with heimarbeiter := true } = nein := by
  decide

/-- **Satz (Unterschriften, Grenzen beidseitig, § 55 Abs 4 ArbVG, § 20 Abs 2 BRWO 1974):**
    4: kein Betriebsrat (`none`), 5–9: 2, 10–19: 4, 20–50: 6, 51–100: 8, 101–200: 9, 201–300: 10, …, 901–1000: 17,
    1001–1400: 18, 1401–1800: 19. -/
theorem unterschriften_grenzen :
    unterschriftenNoetig 4 = none ∧ unterschriftenNoetig 5 = some 2 ∧ unterschriftenNoetig 9 = some 2 ∧
    unterschriftenNoetig 10 = some 4 ∧ unterschriftenNoetig 19 = some 4 ∧ unterschriftenNoetig 20 = some 6 ∧
    unterschriftenNoetig 50 = some 6 ∧ unterschriftenNoetig 51 = some 8 ∧ unterschriftenNoetig 100 = some 8 ∧
    unterschriftenNoetig 101 = some 9 ∧ unterschriftenNoetig 200 = some 9 ∧ unterschriftenNoetig 201 = some 10 ∧
    unterschriftenNoetig 900 = some 16 ∧ unterschriftenNoetig 901 = some 17 ∧ unterschriftenNoetig 1000 = some 17 ∧
    unterschriftenNoetig 1001 = some 18 ∧ unterschriftenNoetig 1400 = some 18 ∧ unterschriftenNoetig 1401 = some 19 := by
  decide

/-- **Befund (§ 55 Abs 4 ArbVG und § 20 Abs 2 BRWO 1974 im Verhältnis zu § 50 Abs 1 ArbVG):** Ab 51 Arbeitnehmern ist die Zahl der
    erforderlichen Unterstützungsunterschriften für jede Betriebsgröße genau vier mehr als die Zahl der zu wählenden
    Betriebsratsmitglieder (`4 + mitgliederzahl n`). Grund: Beide Staffeln wachsen ab 101 in denselben 100er- und ab 1001 in
    denselben 400er-Schritten mit Bruchteilen für voll. -/
theorem unterschriften_ab_51_gleich_vier_plus_mitglieder (n : Nat) (h : 51 ≤ n) :
    unterschriftenNoetig n = some (4 + mitgliederzahl n) := by
  unfold unterschriftenNoetig mitgliederzahl
  repeat' split
  all_goals first | rfl | omega | (congr 1; omega)

/-- **Satz (Wahlwerber nur bis zur Hälfte, § 55 Abs 4):** Bei 20 Arbeitnehmern (3 Mitglieder, 6 Unterschriften) genügen 3 Unterstützer und 3
    Wahlwerber, nicht aber 2 Unterstützer und 4 Wahlwerber (nur 3 werden angerechnet) oder 2 und 3. -/
theorem wahlvorschlag_wahlwerber_haelfte :
    wahlvorschlagGueltig 20 3 3 = some true ∧ wahlvorschlagGueltig 20 2 4 = some false ∧ wahlvorschlagGueltig 20 2 3 = some false ∧
    wahlvorschlagGueltig 20 6 0 = some true ∧ wahlvorschlagGueltig 20 0 6 = some false := by
  decide

/-- **Satz (Abrundung der Hälftezahl bei ungerader Unterschriftenzahl, § 55 Abs 4 Satz 5 ArbVG, § 20 Abs 2 Satz 5 BRWO 1974):**
    Bei 101 Arbeitnehmern sind 9 Unterschriften nötig; die Hälftezahl 4,5 wird auf 4 abgerundet. 5 Unterstützer und 4 Wahlwerber
    genügen, 4 Unterstützer und 5 Wahlwerber nicht (nur 4 Wahlwerber werden angerechnet). -/
theorem wahlvorschlag_wahlwerber_ungerade :
    wahlvorschlagGueltig 101 5 4 = some true ∧ wahlvorschlagGueltig 101 4 5 = some false := by
  decide

/-- **Satz (Tätigkeitsdauer, § 61 Abs 1):** fünf Jahre. -/
theorem taetigkeitsdauer_jahre : taetigkeitsdauerJahre = 5 := rfl

/-- Beendigungsgründe, alle verneint (Beispiel). -/
def keinGrund : Beendigungsgruende :=
  { betriebEingestellt := nein, funktionsunfaehig := nein, enthoben := nein, ruecktritt := nein, wahlFuerUngueltig := nein,
    gleichstellungBeendet := nein, nachAbweisungDerAnfechtung := nein }

/-- **Ausgewiesen (Definition, kein Befund; OGH RS0120847):** Sinkt die Zahl der Arbeitnehmer unter fünf und liegt kein Grund des § 62 vor, endet die Tätigkeitsdauer nicht. `taetigkeitEndet` liest das Feld
`arbeitnehmer` nicht; die Aussage steckt in der Funktion. -/
theorem arbeitnehmerzahl_unter_fuenf_beendet_nicht (n m : Nat) (g : Beendigungsgruende) :
    taetigkeitEndet { arbeitnehmer := n, gruende := g } = taetigkeitEndet { arbeitnehmer := m, gruende := g } ∧
    taetigkeitEndet { arbeitnehmer := 3, gruende := keinGrund } = nein := by
  exact ⟨rfl, by decide⟩

/-- **Satz (Rücktritt beendet, offen bleibt offen, § 62 Z 4):** Ein Rücktritt beendet die Tätigkeitsdauer; ist ein anderer Grund offen und
keiner trifft zu, bleibt das Ergebnis offen. -/
theorem endetVorzeitig_ruecktritt_und_offen :
    endetVorzeitig { keinGrund with ruecktritt := ja } = ja ∧ endetVorzeitig { keinGrund with enthoben := offen } = offen := by
  decide

/-- **Satz (Hälfte, § 62 Z 2):** Bei drei Sollmitgliedern ist ein verbleibendes Mitglied unter der Hälfte, zwei nicht; bei vier Sollmitgliedern sind
zwei genau die Hälfte (nicht darunter), eines darunter. Über der Hälfte bleibt das Ergebnis `offen`, nie `nein`. -/
theorem funktionsunfaehigkeitsIndiz_grenzen :
    funktionsunfaehigkeitsIndiz 3 1 = ja ∧ funktionsunfaehigkeitsIndiz 3 2 = offen ∧
    funktionsunfaehigkeitsIndiz 4 1 = ja ∧ funktionsunfaehigkeitsIndiz 4 2 = offen ∧ funktionsunfaehigkeitsIndiz 4 4 = offen := by
  decide

/-- **Satz (zwei Mitglieder, RS0050976):** Scheidet bei zwei Sollmitgliedern eines aus, wird der Betriebsrat funktionsunfähig, obwohl das
verbleibende Mitglied nicht unter der Hälfte liegt; bei einem Sollmitglied führt das Ausscheiden zu 0 (unter der Hälfte). -/
theorem zwei_mitglieder_eines_weg :
    funktionsunfaehigkeitsIndiz 2 1 = ja ∧ funktionsunfaehigkeitsIndiz 2 2 = offen ∧ funktionsunfaehigkeitsIndiz 1 0 = ja := by
  decide

/-- **Satz (nie `nein`):** Das Indiz verneint die Funktionsunfähigkeit nie; die Aufzählung des § 62 Z 2 ist nicht abschließend („insbesondere“). -/
theorem funktionsunfaehigkeitsIndiz_nie_nein (soll v : Nat) : funktionsunfaehigkeitsIndiz soll v ≠ nein := by
  unfold funktionsunfaehigkeitsIndiz
  split <;> decide

end AustrianLawLean.ArbVG.Wahlrecht
