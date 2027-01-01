import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Übertritt und Versetzung in den Ruhestand (§§ 13, 14, 14a, 15b, 15c BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: § 13 (`NOR40185489`), § 14 (`NOR40220666`), § 15b (`NOR40229996`), § 15c (`NOR40269716`), § 243a (`NOR40269718`),
§ 14a (`NOR40133769`).
§ 15c gilt in dieser Fassung seit 1. Jänner 2026, § 243a ist der Übergang zu § 15c Abs 1. Eine kundgemachte künftige Fassung gibt es nicht.
Personenkreis: Beamtinnen und Beamte des Bundes (§ 1 BDG). Vertragsbedienstete, Landes- und Gemeindebeamte und Richter
fallen nicht darunter, ebenso wenig Universitätsdozentinnen, -dozenten, -assistentinnen, -assistenten und Lehrpersonen
nach §§ 171a, 178a und 191 (Übertritt mit Ablauf des Studienjahres; Paket 5). Das Gehalt
und die Höhe der Pension (Pensionsgesetz 1965, Abschläge, Ruhegenuss) sind nicht Gegenstand dieses Moduls (AP 133).
An Universitäten endet der Dienststand erst mit dem Studienjahr (§§ 163, 171a, 178a, 191; siehe `BDG.UniversitaetsLehrer`), nicht hier gerechnet.

Zitate:
* **§ 13 Abs 1 BDG:** „Der Beamte tritt mit Ablauf des Monats, in dem er sein 65. Lebensjahr vollendet, in den Ruhestand
  („gesetzliches Pensionsalter“).“
* **§ 13 Abs 2 BDG:** „Der zuständige Bundesminister kann den Übertritt des Beamten in den Ruhestand aufschieben, falls an
  seinem Verbleiben im Dienststand ein wichtiges dienstliches Interesse besteht. Der Aufschub darf jeweils höchstens für ein
  Jahr und insgesamt für höchstens fünf Jahre ausgesprochen werden.“
* **§ 14 Abs 1 und 2 BDG:** „Die Beamtin oder der Beamte ist von Amts wegen oder auf ihren oder seinen Antrag in den Ruhestand
  zu versetzen, wenn sie oder er dauernd dienstunfähig ist. (2) Die Beamtin oder der Beamte ist dienstunfähig, wenn sie oder er
  infolge ihrer oder seiner gesundheitlichen Verfassung ihre oder seine dienstlichen Aufgaben nicht erfüllen und ihr oder ihm im
  Wirkungsbereich ihrer oder seiner Dienstbehörde kein mindestens gleichwertiger Arbeitsplatz zugewiesen werden kann, dessen
  Aufgaben sie oder er nach ihrer oder seiner gesundheitlichen Verfassung zu erfüllen imstande ist und der ihr oder ihm mit
  Rücksicht auf ihre oder seine persönlichen, familiären und sozialen Verhältnisse billigerweise zugemutet werden kann.“
* **§ 14 Abs 7 Satz 1 und 2 BDG:** „Solange über eine zulässige und rechtzeitige Beschwerde gegen eine Versetzung in den
  Ruhestand nicht entschieden ist, gilt der Beamte als beurlaubt. Die Beurlaubung endet mit dem Antritt einer neuen
  Verwendung gemäß Abs. 5.“
* **§ 14a BDG:** „Bei Zusammentreffen von Verfahren nach § 14 und von Verfahren nach den §§ 38 oder 40 Abs. 2 ruht das
  jeweils später eingeleitete Verfahren bis zum Abschluss des jeweils früher eingeleiteten Verfahrens.“
* **§ 14 Abs 4 BDG:** „Die Versetzung in den Ruhestand wird mit Ablauf jenes Monats wirksam, in dem sie rechtskräftig wird.“
* **§ 14 Abs 5 Satz 1 und 2 BDG:** „Die Ruhestandsversetzung tritt nicht ein, wenn der Beamtin oder dem Beamten spätestens mit
  dem Tag vor ihrer Wirksamkeit mit ihrer oder seiner Zustimmung für die Dauer von längstens zwölf Monaten vorübergehend ein
  anderer Arbeitsplatz zugewiesen wird, dessen Anforderungen sie oder er zu erfüllen imstande ist. Mehrere aufeinander
  folgende Zuweisungen sind zulässig, sofern sie insgesamt die Dauer von zwölf Monaten nicht überschreiten.“
* **§ 14 Abs 8 BDG:** „Die Versetzung in den Ruhestand nach Abs. 4 oder 5 tritt während einer (vorläufigen) Suspendierung
  gemäß § 112 oder einer Dienstenthebung gemäß § 40 des Heeresdisziplinargesetzes 2014 – HDG 2014, BGBl. I Nr. 2/2014 (WV),
  nicht ein.“
* **§ 15b Abs 1 BDG („Schwerarbeitspension“):** „Die Beamtin oder der Beamte kann durch schriftliche Erklärung, aus dem Dienststand
  ausscheiden zu wollen, ihre oder seine Versetzung in den Ruhestand bewirken, wenn sie oder er zum Zeitpunkt der Wirksamkeit der
  Versetzung in den Ruhestand eine nach dem vollendeten 18. Lebensjahr zurückgelegte ruhegenussfähige Gesamtdienstzeit
  (pensionswirksame Zeit bei Beamtinnen und Beamten, auf die § 1 Abs. 14 des Pensionsgesetzes 1965, BGBl. Nr. 340/1965,
  anzuwenden ist) von 504 Monaten, davon mindestens 120 Schwerarbeitsmonate innerhalb der letzten 240 Kalendermonate vor dem
  Zeitpunkt der Wirksamkeit der Versetzung in den Ruhestand, aufweist. Die Versetzung in den Ruhestand kann frühestens mit
  Ablauf des Monats in Anspruch genommen werden, in dem das 60. Lebensjahr vollendet wird.“
* **§ 15b Abs 2 Satz 1 BDG:** „Ein Schwerarbeitsmonat ist jeder Kalendermonat, in dem mindestens 15 Tage Schwerarbeit vorliegen.“
* **§ 15b Abs 4 BDG:** „Die Versetzung in den Ruhestand wird mit Ablauf des Monats wirksam, den die Beamtin oder der Beamte
  bestimmt, frühestens jedoch mit Ablauf des dritten Monats, der der Abgabe der Erklärung folgt. Hat die Beamtin oder der Beamte
  keinen oder einen früheren Zeitpunkt bestimmt, so wird die Versetzung in den Ruhestand ebenfalls mit Ablauf des dritten
  Monats wirksam, der der Abgabe der Erklärung folgt.Wurde die Anzahl der Schwerarbeitsmonate noch nicht gemäß Abs. 3
  festgestellt, wird die Versetzung in den Ruhestand erst mit Ablauf des sechsten Monats wirksam, der der Abgabe der Erklärung
  folgt.“
* **§ 15b Abs 6 Satz 1 und 2 BDG:** „Die Erklärung nach Abs. 1 kann frühestens zwölf Monate vor dem beabsichtigten
  Wirksamkeitstermin der Ruhestandsversetzung abgegeben und bis spätestens einen Monat vor ihrem Wirksamwerden widerrufen
  werden. Diese Frist erhöht sich auf drei Monate, wenn die Beamtin oder der Beamte eine Funktion oder einen Arbeitsplatz
  innehat, die oder der nach den §§ 2 bis 4 des Ausschreibungsgesetzes 1989 – AusG, BGBl. Nr. 85/1989, auszuschreiben sind.“
* **§ 15c Abs 1 BDG („Korridorpension“):** „Die Beamtin oder der Beamte kann durch schriftliche Erklärung, aus dem Dienststand
  ausscheiden zu wollen, ihre oder seine Versetzung in den Ruhestand frühestens mit Ablauf des Monats bewirken, in dem sie oder
  er ihr oder sein 63. Lebensjahr vollendet hat, wenn sie oder er zum Zeitpunkt der Wirksamkeit der Versetzung in den Ruhestand
  eine ruhegenussfähige Gesamtdienstzeit (pensionswirksame Zeit) von 504 Monaten aufweist.“
* **§ 15c Abs 2 und 3 BDG:** „§ 15b Abs. 4 bis 6 ist sinngemäß anzuwenden. (3) Die nach Abs. 1 erforderliche ruhegenussfähige
  Gesamtdienstzeit verringert sich um die Zeiten der Kindererziehung gemäß § 25a Abs. 3 und 7 Pensionsgesetz 1965, die nicht
  ruhegenussfähig sind, jedoch um höchstens sechs Monate pro Kind. Sich überlagernde Zeiten der Kindererziehung zählen für jedes
  Kind gesondert.“
* **§ 243a BDG (Einleitung):** „§ 15c Abs. 1 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, ist auf Versetzungen in den
  Ruhestand durch Erklärung, die nach Ablauf des 31. Dezember 2025 wirksam werden, so anzuwenden, dass 1. an die Stelle des vollendeten 63.
  Lebensjahres das in der rechten Spalte genannte Alter (in vollendeten Jahren und Monaten) tritt, wenn die Beamtin oder der Beamte in dem in
  der linken Spalte genannten Zeitraum geboren ist“. Die Tabelle gibt für Geburten vor dem 1. 1. 1964 ein Alter von 62 Jahren, dann je Vierteljahr
  zwei Monate mehr bis 62 Jahre und 10 Monate (Geburt 1. 1. bis 31. 3. 1965). Z 2 ersetzt die 504 Monate bei Geburt vor dem 1. 1. 1964 durch 480, dann je
  Vierteljahr um zwei Monate mehr bis 502 Monate (Geburt 1. 7. bis 30. 9. 1966).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §13" --gericht Vwgh --text` (19 Treffer, die ersten zehn gelesen) und
`ris.py judikatur "BDG 1979 §14" --gericht Vwgh --text` (668 Treffer, die ersten zehn gelesen).
* **VwGH 2010/12/0091 (ECLI:AT:VWGH:2011:2010120091.X01):** »Der "Übertritt in den Ruhestand" infolge Erreichens der Altersgrenze
  erfolgt ebenso wie die "Versetzung in den Ruhestand durch Erklärung" bei Vorliegen der jeweils normierten Voraussetzungen,
  ohne dass es dazu eines "konstitutiven" Bescheides der Dienstbehörde bedürfte«. Das Modell rechnet deshalb den Übertritt nach
  § 13 Abs 1 und die Wirksamkeit nach den §§ 15b, 15c aus den Daten, ohne einen Bescheid vorauszusetzen.
* **VwGH Ra 2023/12/0042 (ECLI:AT:VWGH:2025:RA2023120042.L01, Stammrechtssatz):** »Im Zusammenhang mit der Beurteilung der
  Dienstunfähigkeit eines Bediensteten kommt es nicht auf einen nach Organisationsnormen gesollten Zustand an, entscheidend sind
  vielmehr die nach Maßgabe der herrschenden Weisungslage wirksam zugewiesenen Arbeitsplatzaufgaben«. Ob jemand die Aufgaben
  nicht erfüllen kann, ist Parameter des Modells (Wertung, gestützt auf Befund und Gutachten nach § 14 Abs 3).
* **VwGH 2011/12/0007 (ECLI:AT:VWGH:2012:2011120007.X04):** »Der Antrag eines im Ruhestand befindlichen Beamten auf rückwirkende
  Ruhestandsversetzung ist mangels irgendeiner Rechtsgrundlage für eine rechtsgestaltende rückwirkende Ruhestandsversetzung
  unzulässig.« Das Modell kennt deshalb keine Versetzung mit Wirkung vor dem Monat der Rechtskraft.
* Eine Entscheidung dazu, in welchem Monat jemand sein Lebensjahr vollendet, der am Ersten eines Monats Geburtstag hat, wurde in
  der Abfrage zu § 13 nicht gefunden (siehe die Lesart unten).

## Befunde

* **Der Erste im Monat (`erster_im_monat_geht_frueher`):** Nach der Konvention des Repositories (`Grundlagen.Lebensalter`: Ein Lebensjahr ist mit
  Ablauf des Vortags des Geburtstags vollendet, VwGH 95/08/0240) liegt die Vollendung des 65. Lebensjahres bei einem Geburtstag am
  1. Juni im Mai. Wer am 1. Juni 1962 geboren ist, tritt mit Ablauf des 31. Mai 2027 in den Ruhestand, wer am 2. Juni 1962
  geboren ist, erst mit Ablauf des 30. Juni 2027. Das ist die Anwendung der Konvention auf § 13, keine Entscheidung zu § 13: **Lesart.**
* **Korridorpension (`korridor_zwei_jahre_vor_65`):** Der früheste Termin der Korridorpension (63) liegt 24 Monate vor dem
  gesetzlichen Pensionsalter und der der Schwerarbeitspension (60) 60 Monate davor, jeweils bei einem Geburtstag, der nicht am
  29. Februar liegt (Beispiele). Sie verlangt 504 Monate Gesamtdienstzeit, bei Kindererziehungszeiten bis zu 6 Monate weniger je Kind
  (`korridor_erforderliche_monate_untergrenze`).
* **Übergangstabelle (`korridor_stufen_grenzen`, AP 167):** Für Erklärungen, die ab 1. 1. 2026 wirksam werden, gilt für die Geburtsjahrgänge bis
  31. 3. 1965 (Alter) und bis 30. 9. 1966 (Dienstzeit) das Alter und die Dienstzeit der Tabelle des § 243a (`korridorAlterMonate`,
  `korridorDienstzeitMonate`), nicht 63 Jahre und 504 Monate; das Modell hatte bis AP 167 für alle Jahrgänge 63 und 504 angenommen und ist
  hier berichtigt. Wirksamkeiten vor 2026 sind nicht modelliert (`Fruehpension.fruehereFassung`).
* **Aufschub (`aufschub_zulaessig`):** Der Aufschub nach § 13 Abs 2 ist je Entscheidung höchstens zwölf Monate und insgesamt höchstens
  60 Monate zulässig (`aufschub_hoechstens_fuenf_jahre`).
* **Dienstunfähigkeit (`dienstunfaehig_nur_ohne_gleichwertigen_arbeitsplatz`):** Wer dauernd nicht leisten kann, aber auf einen
  gleichwertigen zumutbaren Arbeitsplatz wechseln kann, ist nicht dienstunfähig. Die Ruhestandsversetzung tritt während einer
  Suspendierung nie ein (`kein_ruhestand_bei_suspendierung`) und wird durch eine zugestimmte Zuweisung bis zu zwölf Monate abgewendet.
* **Wirksamkeit der Erklärung (`erklaerung_wirksam_nie_vor_drei_monaten`):** Eine Erklärung nach § 15b oder § 15c wird frühestens mit
  Ablauf des dritten Monats nach der Abgabe wirksam, bei noch nicht festgestellten Schwerarbeitsmonaten des sechsten.

**Annahmen:** Zeiten sind ganze Tage und Monate. Der Aufschub verschiebt den Übertritt um die gewährten Monate. Auf die Korridorpension
wendet das Modell die Sechs-Monats-Frist des § 15b Abs 4 Satz 3 nicht an, weil es dort keine Feststellung von Schwerarbeitsmonaten
gibt (sinngemäß, § 15c Abs 2). Das ist eine Lesart ohne Rechtsprechungsfund. Die Zwölf-Monats-Grenze für die Erklärung
(§ 15b Abs 6 Satz 1) rechnet nach Monaten (`erklaerungZuFrueh`: Wirksamkeitsmonat minus Abgabemonat über 12); sie
lässt also eine Erklärung am Ersten des Monats zu, die nach dem Tag gerechnet (zwölf Monate vor dem Monatsletzten) zu früh wäre.

**Mutation:** Die Sätze zu `folgetag`, `vortag` und `summe_begrenzt` betreffen Hilfsfunktionen und haben keinen brechenden Mutanten. Der Mutant, der in `korridorpension` den 1. Jänner 2026 auf den 2. verschiebt, ändert den Monatsindex nicht. `≤` statt `<` in `ruhestandsverfahrenRuht` ist gleichwertig, weil der Gleichstand vorher abgefangen ist.

## Nicht modelliert

* Die Höhe von Ruhegenuss und Abschlägen (Pensionsgesetz 1965, AP 133), die Zeiten, die zur ruhegenussfähigen Gesamtdienstzeit zählen
  (§ 15b Abs 1 verweist auf § 1 Abs 14 PG 1965), und die Verordnung der Bundesregierung, was Schwerarbeit ist (§ 15b Abs 2 Satz 2).
* Die Zählung der Schwerarbeitsmonate in den letzten 240 Kalendermonaten vor der Wirksamkeit (§ 15b Abs 1 Satz 1): Die Zahl ist Eingabe;
  ob die Voraussetzungen schon früher, ab Vollendung des 60. Lebensjahres, erfüllt waren (Satz 3), ebenfalls.
* Ob das wichtige dienstliche Interesse (§ 13 Abs 2) vorliegt, die Gutachten (§ 14 Abs 3), der Dienstgeberbeitrag
  (§ 14 Abs 6) und das Heeresdisziplinargesetz.
* Ob Beamte der Länder und Gemeinden, Richter (RStDG), Lehrer (Sonderregeln) oder Berufssoldaten dieselben Grenzen haben.
* Die Wege in den Ruhestand nach §§ 236b ff (lange Dienstzeit, Übergang nach Geburtsdatum) stehen in `BDG.Langzeitruhestand`; der
  Übertritt nach Universitätsregeln (§§ 171a, 178a, 191) steht in Paket 5.

@nicht-modelliert p14/abs3: Befund und Gutachten holt die Behörde bei der BVAEB oder Pensionsversicherungsanstalt ein; das Modell nimmt die Beurteilung als Eingabe
@nicht-modelliert p14/abs6: der Dienstgeberbeitrag entfällt ab der ersten Zuweisung; er betrifft den Bund und ändert nichts an den Rechten des Beamten
@nicht-modelliert p15b/abs2/satz2: was Schwerarbeit ist, regelt eine Verordnung der Bundesregierung; die Tage je Monat sind Eingabe

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 14, 14a, 15b, 15c BDG (Ruhestand mit 65, Dienstunfähigkeit, Schwerarbeits- und Korridorpension), VwGH Ra 2023/12/0042, 2010/12/0091, 2011/12/0007 | `folgetag_vortag`, `vollendungstag_vollendet`, `aufschub_zulaessig`, `aufschub_hoechstens_fuenf_jahre`, `folgetag_monatsletzter_tag`, `erster_im_monat_geht_frueher`, `ruhestand_beginnt_am_monatsersten`, `dienstunfaehig_nur_ohne_gleichwertigen_arbeitsplatz`, `kein_ruhestand_bei_suspendierung`, `erklaerung_wirksam_nie_vor_drei_monaten`, `summe_begrenzt`, `korridor_erforderliche_monate_untergrenze`, `korridor_zwei_jahre_vor_65`, `bdg_aufschub_braucht_interesse`, `bdg_versetzung_beispiele`, `bdg_nach_zuweisung_beispiele`, `bdg_beurlaubung_waehrend_beschwerde`, `bdg_verfahren_ruht_beispiele`, `bdg_feststellung_beispiele`, `bdg_widerruf_und_suspendierung`, `bdg_korridor_stufen_grenzen`, `bdg_pensionsgrenzen`, `bdg_schwerarbeit_gewahrt`, `bdg_zaehlweise_grenzen`

namespace AustrianLawLean.BDG.Ruhestand

open Grundlagen
open Grundlagen.Datum

/-- Der Monatsletzte des Monats von `d`. -/
def monatsletzter (d : Datum) : Datum := ⟨d.jahr, d.monat, tageImMonat d.jahr d.monat⟩

/-- Der Monatsindex: Jahr mal 12 plus Monat minus 1 (für Rechnen mit Monaten). -/
def monatsindex (d : Datum) : Nat := d.jahr * 12 + d.monat - 1

/-- Der Tag, an dem das `n`-te Lebensjahr vollendet ist: der Vortag des `n`-ten Geburtstags (Konvention des
    Repositories nach VwGH 95/08/0240, siehe `Grundlagen.Lebensalter`). -/
def vollendungstag (geb : Datum) (n : Nat) : Datum := vortag (geburtstag geb n)

/-- Der Folgetag des Vortags eines gültigen Datums (ab dem Jahr 1) ist das Datum selbst. -/
theorem folgetag_vortag (d : Datum) (hd : d.gueltig = true) (hj : 0 < d.jahr) : folgetag (vortag d) = d := by
  obtain ⟨j, m, t⟩ := d
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  simp only at hj h1 h2 h3 h4
  unfold vortag folgetag
  by_cases ht : 1 < t
  · have hlt : t - 1 < tageImMonat j m := by omega
    simp [ht, hlt]
    omega
  · have ht1 : t = 1 := by omega
    subst ht1
    by_cases hm : 1 < m
    · have hlast : ¬ (tageImMonat j (m - 1) < tageImMonat j (m - 1)) := Nat.lt_irrefl _
      have hm12 : m - 1 < 12 := by omega
      simp [hm, hlast, hm12]
      omega
    · have hm1 : m = 1 := by omega
      subst hm1
      simp [tageImMonat]
      omega

/-- Der Tag, an dem man vollendet hat, ist der Tag, bis zu dessen Ablauf die Vollendung nach `vollendetBisAblauf` eintritt
    (für einen gültigen Geburtstag ab dem Jahr 1). -/
theorem vollendungstag_vollendet (geb : Datum) (n : Nat) (hg : (geburtstag geb n).gueltig = true)
    (hj : 0 < (geburtstag geb n).jahr) :
    vollendetBisAblauf geb (vollendungstag geb n) n = true := by
  unfold vollendetBisAblauf vollendungstag
  rw [folgetag_vortag _ hg hj]
  simp [le]

/-! ## Übertritt in den Ruhestand (§ 13 BDG) -/

/-- § 13 Abs 1: Das gesetzliche Pensionsalter.
    @key p13/abs1 -/
def gesetzlichesPensionsalter : Nat := 65

/-- § 13 Abs 1 BDG: Der letzte Tag im Dienststand ohne Aufschub: der Monatsletzte des Monats, in dem das 65. Lebensjahr vollendet
    wird. -/
def letzterDiensttagOhneAufschub (geb : Datum) : Datum :=
  monatsletzter (vollendungstag geb gesetzlichesPensionsalter)

/-- § 13 Abs 1 und 2 BDG: Der letzte Tag im Dienststand bei einem Aufschub um `aufschubMonate` Monate (die Entscheidung des
    Ministers ist der Parameter). -/
def letzterDiensttag (geb : Datum) (aufschubMonate : Nat) : Datum :=
  monatsletzter (plusMonate (vollendungstag geb gesetzlichesPensionsalter) aufschubMonate)

/-- Status eines Beamten an einem Stichtag. -/
inductive Status where
  /-- Im Dienststand. -/
  | dienststand
  /-- Im Ruhestand. -/
  | ruhestand
  deriving DecidableEq, Repr

/-- Status am `stichtag` nach § 13 Abs 1 und 2: im Ruhestand ab dem Tag nach dem letzten Tag des Dienststands. -/
def status (geb : Datum) (aufschubMonate : Nat) (stichtag : Datum) : Status :=
  if lt (letzterDiensttag geb aufschubMonate) stichtag then .ruhestand else .dienststand

/-- § 13 Abs 2 Satz 2: Die Dauergrenzen der Aufschübe: jeder höchstens zwölf Monate, zusammen höchstens 60 Monate.
    Das ist notwendig, nicht hinreichend: Der Aufschub braucht auch das wichtige dienstliche Interesse
    (`aufschubMoeglich`).

    @key p13/abs2/satz2 -/
def aufschubZulaessig (einzelne : List Nat) : Bool :=
  einzelne.all (· ≤ 12) && decide (einzelne.sum ≤ 60)

/-- § 13 Abs 2: Kommt ein Aufschub in Betracht? Bundesministerin oder Bundesminister „kann“ aufschieben, wenn am
    Verbleib ein wichtiges dienstliches Interesse besteht (Wertung) und die Dauergrenzen eingehalten sind; ein
    Anspruch folgt daraus nicht.

    @key p13/abs2/satz1 -/
def aufschubMoeglich (wichtigesInteresse : Grundlagen.Wertung.Wertung) (einzelne : List Nat) :
    Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und wichtigesInteresse (Grundlagen.Wertung.Wertung.ofBool (aufschubZulaessig einzelne))

/-- Beispiele: Ohne Interesse nein, mit offenem Interesse offen, über zwölf Monate je Entscheidung nein. -/
theorem bdg_aufschub_braucht_interesse :
    aufschubMoeglich .ja [12] = .ja ∧ aufschubMoeglich .nein [12] = .nein ∧
    aufschubMoeglich .offen [12] = .offen ∧ aufschubMoeglich .ja [13] = .nein := by
  decide

/-- Befund: Der Aufschub ist je Entscheidung höchstens zwölf Monate und insgesamt höchstens fünf Jahre zulässig;
    eine Entscheidung über 13 Monate oder sechs Entscheidungen zu zwölf Monaten sind es nicht. -/
theorem aufschub_zulaessig :
    aufschubZulaessig [12, 12, 12, 12, 12] = true ∧ aufschubZulaessig [13] = false ∧
    aufschubZulaessig [12, 12, 12, 12, 12, 1] = false ∧ aufschubZulaessig [] = true := by
  decide

/-- Befund: Ist der Aufschub zulässig, so beträgt er insgesamt höchstens fünf Jahre. -/
theorem aufschub_hoechstens_fuenf_jahre (l : List Nat) (h : aufschubZulaessig l = true) : l.sum ≤ 60 := by
  unfold aufschubZulaessig at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Der Monatsletzte hat den Tag 1 des Folgemonats als Folgetag. -/
theorem folgetag_monatsletzter_tag (d : Datum) : (folgetag (monatsletzter d)).tag = 1 := by
  unfold folgetag monatsletzter
  simp only [Nat.lt_irrefl, ite_false]
  split <;> rfl

/-- Befund (**Lesart**): Wer am Ersten eines Monats geboren ist, tritt einen Monat früher in den Ruhestand als jemand, der am
    Zweiten geboren ist: Das 65. Lebensjahr ist mit Ablauf des Vortags des Geburtstags vollendet. Geburt 1. 6. 1962: letzter
    Diensttag 31. 5. 2027; Geburt 2. 6. 1962: 30. 6. 2027; Geburt 15. 5. 1962: 31. 5. 2027. -/
theorem erster_im_monat_geht_frueher :
    letzterDiensttagOhneAufschub ⟨1962, 6, 1⟩ = ⟨2027, 5, 31⟩ ∧
    letzterDiensttagOhneAufschub ⟨1962, 6, 2⟩ = ⟨2027, 6, 30⟩ ∧
    letzterDiensttagOhneAufschub ⟨1962, 5, 15⟩ = ⟨2027, 5, 31⟩ := by
  decide

/-- Beispiele: Der Status wechselt am Tag nach dem letzten Diensttag; ein Aufschub um zwölf Monate verschiebt ihn. -/
example :
    status ⟨1962, 5, 15⟩ 0 ⟨2027, 5, 31⟩ = .dienststand ∧
    status ⟨1962, 5, 15⟩ 0 ⟨2027, 6, 1⟩ = .ruhestand ∧
    status ⟨1962, 5, 15⟩ 12 ⟨2027, 6, 1⟩ = .dienststand ∧
    status ⟨1962, 5, 15⟩ 12 ⟨2028, 6, 1⟩ = .ruhestand := by
  decide

/-- Befund: Der Ruhestand beginnt immer an einem Monatsersten (der Tag nach einem Monatsletzten). -/
theorem ruhestand_beginnt_am_monatsersten (geb : Datum) (aufschub : Nat) :
    (folgetag (letzterDiensttag geb aufschub)).tag = 1 := by
  unfold letzterDiensttag
  exact folgetag_monatsletzter_tag _

/-! ## Versetzung wegen Dienstunfähigkeit (§ 14 BDG) -/

/-- Sachverhalt für die Dienstunfähigkeit (§ 14 Abs 1 und 2). -/
structure Dienstunfaehigkeit where
  /-- Die Beamtin oder der Beamte kann infolge der gesundheitlichen Verfassung die dienstlichen Aufgaben dauernd nicht
      erfüllen (Befund und Gutachten nach Abs 3). -/
  dauerndNichtErfuellbar : Bool
  /-- Es kann ein mindestens gleichwertiger Arbeitsplatz im Wirkungsbereich der Dienstbehörde zugewiesen werden, dessen
      Aufgaben nach der Gesundheit erfüllbar sind und der billigerweise zumutbar ist (Abs 2). -/
  gleichwertigerArbeitsplatzZumutbar : Bool
  deriving DecidableEq, Repr

/-- § 14 Abs 1 und 2: dauernd dienstunfähig.
    @key p14/abs2 -/
def dienstunfaehig (d : Dienstunfaehigkeit) : Bool :=
  d.dauerndNichtErfuellbar && !d.gleichwertigerArbeitsplatzZumutbar

/-- Befund: Dienstunfähig ist nur, wer die Aufgaben dauernd nicht erfüllen kann und keinen gleichwertigen, zumutbaren
    Arbeitsplatz erhalten kann. -/
theorem dienstunfaehig_nur_ohne_gleichwertigen_arbeitsplatz (d : Dienstunfaehigkeit)
    (h : dienstunfaehig d = true) : d.gleichwertigerArbeitsplatzZumutbar = false := by
  unfold dienstunfaehig at h
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
  exact h.2

/-- Eine vorübergehende Zuweisung eines anderen Arbeitsplatzes nach § 14 Abs 5. -/
structure Zuweisung where
  /-- Tag der Zuweisung. -/
  am : Datum
  /-- Insgesamt zugewiesene Dauer in Monaten (mehrere aufeinanderfolgende Zuweisungen zusammen). -/
  monate : Nat
  /-- Die Beamtin oder der Beamte hat zugestimmt. -/
  zugestimmt : Bool
  /-- Die Anforderungen des neuen Arbeitsplatzes kann sie oder er erfüllen. -/
  anforderungenErfuellbar : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Ruhestandsversetzung wegen Dienstunfähigkeit. -/
inductive Ruhestandsversetzung where
  /-- Nicht dienstunfähig: keine Versetzung. -/
  | nichtDienstunfaehig
  /-- Die Versetzung ist mit Ablauf dieses Monatsletzten wirksam (Abs 4). -/
  | wirksamMitAblauf (tag : Datum)
  /-- Die Versetzung tritt wegen einer (vorläufigen) Suspendierung nicht ein (Abs 8). -/
  | nichtEingetretenSuspendiert
  /-- Sie tritt wegen einer zugestimmten Zuweisung für höchstens zwölf Monate nicht ein (Abs 5). -/
  | abgewendetDurchZuweisung
  deriving DecidableEq, Repr

/-- § 14 Abs 1, 4, 5 und 8: Wirkung der Versetzung (von Amts wegen oder auf Antrag) bei Rechtskraft am Tag
    `rechtskraft`. `suspendiert` meint eine (vorläufige) Suspendierung oder eine Dienstenthebung nach § 40 HDG 2014.
    Die Zuweisung wendet die Versetzung nur ab, wenn sie spätestens bis zum Monatsletzten erfolgt (Lesart zu „spätestens
    mit dem Tag vor ihrer Wirksamkeit“), zugestimmt ist, höchstens zwölf Monate dauert und die Anforderungen erfüllbar
    sind.

    @key p14/abs1, p14/abs4, p14/abs5/satz1, p14/abs5/satz2, p14/abs8 -/
def versetzungWegenDienstunfaehigkeit (d : Dienstunfaehigkeit) (rechtskraft : Datum) (suspendiert : Bool)
    (z : Option Zuweisung) : Ruhestandsversetzung :=
  if !dienstunfaehig d then .nichtDienstunfaehig
  else if suspendiert then .nichtEingetretenSuspendiert
  else match z with
    | some zw =>
      if zw.zugestimmt && zw.anforderungenErfuellbar && le zw.am (monatsletzter rechtskraft) && zw.monate ≤ 12 then .abgewendetDurchZuweisung
      else .wirksamMitAblauf (monatsletzter rechtskraft)
    | none => .wirksamMitAblauf (monatsletzter rechtskraft)

/-- Befund: Während einer Suspendierung tritt die Ruhestandsversetzung wegen Dienstunfähigkeit nie ein. -/
theorem kein_ruhestand_bei_suspendierung (d : Dienstunfaehigkeit) (rk : Datum) (z : Option Zuweisung)
    (h : dienstunfaehig d = true) :
    versetzungWegenDienstunfaehigkeit d rk true z = .nichtEingetretenSuspendiert := by
  simp [versetzungWegenDienstunfaehigkeit, h]

/-- Beispiele (alle vier Ausgänge): Die Rechtskraft am 10. 3. 2027 führt zur Wirkung mit Ablauf des 31. 3. 2027; eine
    zugestimmte Zuweisung am 20. 3. für zehn Monate wendet sie ab, eine für 13 Monate, eine nicht erfüllbare oder eine
    nicht zugestimmte nicht. -/
theorem bdg_versetzung_beispiele :
    let d : Dienstunfaehigkeit := ⟨true, false⟩
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false none = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ true none = .nichtEingetretenSuspendiert ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false (some ⟨⟨2027, 3, 20⟩, 10, true, true⟩) = .abgewendetDurchZuweisung ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false (some ⟨⟨2027, 3, 20⟩, 13, true, true⟩) = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false (some ⟨⟨2027, 4, 1⟩, 6, true, true⟩) = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false (some ⟨⟨2027, 3, 20⟩, 12, true, true⟩) = .abgewendetDurchZuweisung ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false (some ⟨⟨2027, 3, 31⟩, 10, true, true⟩) = .abgewendetDurchZuweisung ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false (some ⟨⟨2027, 3, 20⟩, 10, false, true⟩) = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    versetzungWegenDienstunfaehigkeit d ⟨2027, 3, 10⟩ false (some ⟨⟨2027, 3, 20⟩, 10, true, false⟩) = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    versetzungWegenDienstunfaehigkeit ⟨true, true⟩ ⟨2027, 3, 10⟩ false none = .nichtDienstunfaehig := by
  decide

/-- Wirksamkeit nach dem Ende einer vorübergehenden Verwendung (§ 14 Abs 5 Satz 3, Z 1 bis 3 und Schlussteil). -/
inductive NachZuweisung where
  /-- Die Versetzung wird mit Ablauf dieses Monatsletzten wirksam. -/
  | mitAblauf (tag : Datum)
  /-- Die Verwendung endete an einem Monatsletzten: ob „mit dem Monatsletzten nach Ablauf“ dieser Tag oder der nächste
      Monatsletzte ist, ist offen. -/
  | offenZwischen (frueher spaeter : Datum)
  /-- Keiner der Fälle der Z 1 bis 3 liegt vor. -/
  | nichtWirksam
  deriving DecidableEq, Repr

/-- Der Grund, aus dem die Versetzung nach einer Zuweisung doch wirksam wird (§ 14 Abs 5 Z 1 bis 3). -/
inductive ZuweisungsEnde where
  /-- Z 1: Einer weiteren Zuweisung wird nicht zugestimmt. -/
  | weitereNichtZugestimmt
  /-- Z 2: Die Verwendung endet ohne weitere Zuweisung oder vorzeitig. -/
  | beendet
  /-- Z 3: Der dauernden Zuweisung wird spätestens nach Ablauf des zwölften Monats nicht zugestimmt. -/
  | dauerhafteNichtZugestimmt
  /-- Keiner der drei Fälle. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 14 Abs 5 Satz 3 und Schlussteil: Wann wird die abgewendete Versetzung doch wirksam? `verwendungsEnde` ist der
    letzte Tag der jeweiligen vorübergehenden Verwendung. Während einer Suspendierung tritt sie nicht ein (Abs 8).

    @key p14/abs5/satz3, p14/abs5/z1, p14/abs5/z2, p14/abs5/z3, p14/abs5/s1 -/
def wirksamNachZuweisung (grund : ZuweisungsEnde) (verwendungsEnde : Datum) (suspendiert : Bool) : NachZuweisung :=
  if suspendiert || grund == .keiner then .nichtWirksam
  else if verwendungsEnde.tag == tageImMonat verwendungsEnde.jahr verwendungsEnde.monat then
    .offenZwischen verwendungsEnde (monatsletzter (plusMonate verwendungsEnde 1))
  else .mitAblauf (monatsletzter verwendungsEnde)

/-- Beispiele: Ende der Verwendung am 15. 5. 2027 führt zum 31. 5. 2027; Ende am 31. 5. 2027 ist offen zwischen 31. 5. und
    30. 6.; während einer Suspendierung oder ohne Fall der Z 1 bis 3 wird sie nicht wirksam. -/
theorem bdg_nach_zuweisung_beispiele :
    wirksamNachZuweisung .beendet ⟨2027, 5, 15⟩ false = .mitAblauf ⟨2027, 5, 31⟩ ∧
    wirksamNachZuweisung .weitereNichtZugestimmt ⟨2027, 5, 31⟩ false = .offenZwischen ⟨2027, 5, 31⟩ ⟨2027, 6, 30⟩ ∧
    wirksamNachZuweisung .dauerhafteNichtZugestimmt ⟨2027, 5, 30⟩ false = .mitAblauf ⟨2027, 5, 31⟩ ∧
    wirksamNachZuweisung .beendet ⟨2027, 5, 15⟩ true = .nichtWirksam ∧
    wirksamNachZuweisung .keiner ⟨2027, 5, 15⟩ false = .nichtWirksam := by
  decide

/-- § 14 Abs 7: Gilt die Person als beurlaubt? Solange über eine zulässige und rechtzeitige Beschwerde gegen die
    Versetzung nicht entschieden ist; die Beurlaubung endet mit dem Antritt einer neuen Verwendung nach Abs 5.

    @key p14/abs7/satz1, p14/abs7/satz2 -/
def giltAlsBeurlaubt (beschwerdeZulaessigUndRechtzeitig entschieden neueVerwendungAngetreten : Bool) : Bool :=
  beschwerdeZulaessigUndRechtzeitig && !entschieden && !neueVerwendungAngetreten

/-- Beispiele: Nur bei zulässiger, rechtzeitiger und unerledigter Beschwerde ohne neue Verwendung. -/
theorem bdg_beurlaubung_waehrend_beschwerde :
    giltAlsBeurlaubt true false false = true ∧ giltAlsBeurlaubt false false false = false ∧
    giltAlsBeurlaubt true true false = false ∧ giltAlsBeurlaubt true false true = false := by
  decide

/-! ## Versetzung in den Ruhestand durch Erklärung (§§ 15b, 15c BDG) -/

/-- § 14a: Treffen Verfahren nach § 14 und nach den §§ 38 oder 40 Abs 2 zusammen, ruht das später eingeleitete
    bis zum Abschluss des früher eingeleiteten. `none`, wenn sie am selben Tag eingeleitet wurden (der Text regelt
    das nicht); Ergebnis `true`: das Ruhestandsverfahren ruht.

    @key p14a/t1 -/
def ruhestandsverfahrenRuht (ruhestandEingeleitet versetzungEingeleitet : Nat) (versetzungAbgeschlossen : Bool) :
    Option Bool :=
  if ruhestandEingeleitet == versetzungEingeleitet then none
  else some (versetzungEingeleitet < ruhestandEingeleitet && !versetzungAbgeschlossen)

/-- Beispiele (Tagesnummern): Das jüngere Ruhestandsverfahren ruht, solange das ältere offen ist; das ältere ruht
    nicht; gleichzeitige Einleitung bleibt offen. -/
theorem bdg_verfahren_ruht_beispiele :
    ruhestandsverfahrenRuht 20 10 false = some true ∧ ruhestandsverfahrenRuht 20 10 true = some false ∧
    ruhestandsverfahrenRuht 10 20 false = some false ∧ ruhestandsverfahrenRuht 10 10 false = none := by
  decide

/-- § 15b Abs 3: Kann die Feststellung der Schwerarbeitsmonate beantragt werden? Beamte des Dienststandes nach
    Vollendung des 50. Lebensjahres; mit Rechtskraft einer Feststellung ist das Antragsrecht verbraucht.

    @key p15b/abs3/satz1, p15b/abs3/satz2 -/
def feststellungBeantragbar (dienststand vollendet50 rechtskraeftigFestgestellt : Bool) : Bool :=
  dienststand && vollendet50 && !rechtskraeftigFestgestellt

/-- Beispiele: Jede der drei Bedingungen ist nötig. -/
theorem bdg_feststellung_beispiele :
    feststellungBeantragbar true true false = true ∧ feststellungBeantragbar false true false = false ∧
    feststellungBeantragbar true false false = false ∧ feststellungBeantragbar true true true = false := by
  decide

/-- § 15b Abs 2: Ein Schwerarbeitsmonat ist ein Kalendermonat mit mindestens 15 Tagen Schwerarbeit.
    @key p15b/abs2/satz1 -/
def istSchwerarbeitsmonat (tageSchwerarbeit : Nat) : Bool := decide (15 ≤ tageSchwerarbeit)

/-- Zahl der Schwerarbeitsmonate in den letzten 240 Kalendermonaten (§ 15b Abs 1): Die Liste enthält die Tage mit
    Schwerarbeit je Kalendermonat, jüngster Monat zuerst. Nur die ersten 240 Einträge zählen. -/
def schwerarbeitsmonate (tageJeMonat : List Nat) : Nat :=
  ((tageJeMonat.take 240).filter istSchwerarbeitsmonat).length

/-- Beispiel: 14 Tage zählen nicht, 15 Tage zählen; Einträge nach dem 240. Monat zählen nicht. -/
example :
    schwerarbeitsmonate [14, 15, 31, 0, 15] = 3 ∧
    schwerarbeitsmonate (List.replicate 240 0 ++ [20, 20]) = 0 := by
  decide

/-- Stand einer (vorläufigen) Suspendierung oder Dienstenthebung (§ 15b Abs 5). -/
inductive Suspendierungsstand where
  /-- Keine. -/
  | keine
  /-- Sie dauert an. -/
  | andauernd
  /-- Sie hat in diesem Monat (Monatsindex) geendet. -/
  | beendet (monat : Nat)
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer Erklärung nach § 15b oder § 15c. -/
inductive Fruehpension where
  /-- Die Voraussetzungen liegen vor; die Versetzung ist mit Ablauf dieses Monats (Monatsindex) wirksam. -/
  | wirksam (monatsindex : Nat)
  /-- Das erforderliche Lebensjahr ist zum Wirksamkeitsmonat noch nicht vollendet. -/
  | alterNochNichtErreicht
  /-- Es fehlen Monate an der Gesamtdienstzeit. -/
  | gesamtdienstzeitFehlt (fehlend : Nat)
  /-- Es fehlen Schwerarbeitsmonate (nur § 15b). -/
  | schwerarbeitFehlt (fehlend : Nat)
  /-- Die Erklärung wurde mehr als zwölf Monate vor dem Wirksamkeitstermin abgegeben (§ 15b Abs 6). -/
  | erklaerungZuFrueh
  /-- Die Versetzung würde vor dem 1. 1. 2026 wirksam; die frühere Fassung des § 15c (62 Jahre, 480 Monate) ist nicht modelliert. -/
  | fruehereFassung
  deriving DecidableEq, Repr

/-- § 15b Abs 4 (und § 15c Abs 2): Der Monat (Monatsindex), mit dessen Ablauf die Versetzung wirksam wird. `abgabe` ist der Monat
    der Abgabe, `gewuenscht` der bestimmte Monat. Frühestens der dritte Monat nach der Abgabe, bei nicht festgestellten
    Schwerarbeitsmonaten der sechste (`festgestellt = false`).

    @key p15b/abs4/satz1, p15b/abs4/satz2 -/
def wirksamMonat (abgabe : Nat) (gewuenscht : Option Nat) (festgestellt : Bool) : Nat :=
  let fruehest := abgabe + (if festgestellt then 3 else 6)
  match gewuenscht with
  | none => fruehest
  | some g => max fruehest g

/-- Befund: Eine Erklärung wird nie vor Ablauf des dritten Monats nach der Abgabe wirksam, bei noch nicht festgestellten
    Schwerarbeitsmonaten nicht vor dem sechsten. -/
theorem erklaerung_wirksam_nie_vor_drei_monaten (abgabe : Nat) (g : Option Nat) (f : Bool) :
    abgabe + 3 ≤ wirksamMonat abgabe g f ∧ (f = false → abgabe + 6 ≤ wirksamMonat abgabe g f) := by
  unfold wirksamMonat
  cases f <;> cases g <;> simp <;> omega

/-- § 15b Abs 6 Satz 2: Letzter Monat (Monatsindex), in dem die Erklärung ohne Zustimmung widerrufen werden kann: einen Monat vor
    dem Wirksamwerden, drei Monate bei einer ausschreibungspflichtigen Funktion.

    @key p15b/abs6/satz2 -/
def widerrufBisMonat (wirksam : Nat) (ausschreibungspflichtig : Bool) : Nat :=
  wirksam - (if ausschreibungspflichtig then 3 else 1)

/-- § 15b Abs 5 und Abs 6 Satz 4 mit den Monaten als Index: Während einer (vorläufigen) Suspendierung oder
    Dienstenthebung kann die Erklärung nicht wirksam werden; frühestens mit Ablauf des Monats, in dem diese endet.
    `suspendiertBis` ist dieser Monat (`some`), oder es gibt keine Suspendierung (`keine`), oder sie dauert an.

    @key p15b/abs5/satz1, p15b/abs5/satz2 -/
def wirksamTrotzSuspendierung (wirksam : Nat) (s : Suspendierungsstand) : Option Nat :=
  match s with
  | .keine => some wirksam
  | .andauernd => none
  | .beendet monat => some (max wirksam monat)

/-- § 15b Abs 6 Satz 1 bis 4: Ist der Widerruf wirksam? Bis zum Monat des Widerrufs (`widerrufMonat`) ohne Zustimmung
    nur bis `widerrufBisMonat`; später nur mit ausdrücklicher Zustimmung der Dienstbehörde; während einer
    Suspendierung jederzeit.

    @key p15b/abs6/satz1, p15b/abs6/satz3, p15b/abs6/satz4 -/
def widerrufWirksam (wirksam widerrufMonat : Nat) (ausschreibungspflichtig zustimmung suspendiert : Bool) : Bool :=
  suspendiert || zustimmung || decide (widerrufMonat ≤ widerrufBisMonat wirksam ausschreibungspflichtig)

/-- Beispiele (Wirksamkeit Monat 100): ohne Funktion bis Monat 99, mit Funktion bis 97; danach nur mit Zustimmung oder
    während einer Suspendierung. -/
theorem bdg_widerruf_und_suspendierung :
    widerrufWirksam 100 99 false false false = true ∧ widerrufWirksam 100 100 false false false = false ∧
    widerrufWirksam 100 97 true false false = true ∧ widerrufWirksam 100 98 true false false = false ∧
    widerrufWirksam 100 100 false true false = true ∧ widerrufWirksam 100 100 true false true = true ∧
    wirksamTrotzSuspendierung 100 .keine = some 100 ∧ wirksamTrotzSuspendierung 100 .andauernd = none ∧
    wirksamTrotzSuspendierung 100 (.beendet 104) = some 104 ∧ wirksamTrotzSuspendierung 100 (.beendet 98) = some 100 := by
  decide

/-- Das früheste Wirksamkeitsmonat nach dem Alter `n`: der Monat der Vollendung des `n`-ten Lebensjahres (Monatsindex). -/
def fruehestensMonat (geb : Datum) (n : Nat) : Nat := monatsindex (vollendungstag geb n)

/-- § 15b Abs 1 BDG („Schwerarbeitspension“): Prüfung der Erklärung. `gesamtdienstzeit` ist die ruhegenussfähige Gesamtdienstzeit
    nach dem 18. Lebensjahr in Monaten, `schwerarbeit` die Schwerarbeitsmonate in den letzten 240 Kalendermonaten, `abgabe` der
    Monat der Abgabe (Monatsindex) und `gewuenscht` der bestimmte Monat. `schonErfuellt` heißt: Gesamtdienstzeit und
    Schwerarbeitsmonate lagen schon bei Vollendung des 60. Lebensjahres oder zu einem späteren Zeitpunkt vor; dann bleiben sie gewahrt,
    auch wenn im Fenster vor der Wirksamkeit Schwerarbeitsmonate weggefallen sind (Satz 3).

    @key p15b/abs1/satz1, p15b/abs1/satz2, p15b/abs1/satz3 -/
def schwerarbeitspension (geb : Datum) (gesamtdienstzeit schwerarbeit abgabe : Nat) (gewuenscht : Option Nat)
    (festgestellt schonErfuellt : Bool) : Fruehpension :=
  let w := wirksamMonat abgabe gewuenscht festgestellt
  if 12 < w - abgabe then .erklaerungZuFrueh
  else if w < fruehestensMonat geb 60 then .alterNochNichtErreicht
  else if schonErfuellt then .wirksam w
  else if gesamtdienstzeit < 504 then .gesamtdienstzeitFehlt (504 - gesamtdienstzeit)
  else if schwerarbeit < 120 then .schwerarbeitFehlt (120 - schwerarbeit)
  else .wirksam w

/-- § 243a Z 1 BDG: Das für die Korridorpension erforderliche Lebensalter in Monaten (statt 63 Jahren = 756 Monate): 744 (62 Jahre) bei Geburt vor dem 1. 1. 1964,
    dann je Vierteljahr zwei Monate mehr (746, 748, 750, 752, 754), ab Geburt am 1. 4. 1965 756.

    @key p243a/t1, p243a/z1, p243a/s1 -/
def korridorAlterMonate (geb : Datum) : Nat :=
  if lt geb ⟨1964, 1, 1⟩ then 744
  else if lt geb ⟨1964, 4, 1⟩ then 746
  else if lt geb ⟨1964, 7, 1⟩ then 748
  else if lt geb ⟨1964, 10, 1⟩ then 750
  else if lt geb ⟨1965, 1, 1⟩ then 752
  else if lt geb ⟨1965, 4, 1⟩ then 754
  else 756

/-- § 243a Z 2 BDG: Die für die Korridorpension erforderliche ruhegenussfähige Gesamtdienstzeit in Monaten (statt 504): 480 bei Geburt vor dem 1. 1. 1964,
    dann je Vierteljahr zwei Monate mehr (482 bis 502), ab Geburt am 1. 10. 1966 504.

    @key p243a/z2 -/
def korridorDienstzeitMonate (geb : Datum) : Nat :=
  if lt geb ⟨1964, 1, 1⟩ then 480
  else if lt geb ⟨1964, 4, 1⟩ then 482
  else if lt geb ⟨1964, 7, 1⟩ then 484
  else if lt geb ⟨1964, 10, 1⟩ then 486
  else if lt geb ⟨1965, 1, 1⟩ then 488
  else if lt geb ⟨1965, 4, 1⟩ then 490
  else if lt geb ⟨1965, 7, 1⟩ then 492
  else if lt geb ⟨1965, 10, 1⟩ then 494
  else if lt geb ⟨1966, 1, 1⟩ then 496
  else if lt geb ⟨1966, 4, 1⟩ then 498
  else if lt geb ⟨1966, 7, 1⟩ then 500
  else if lt geb ⟨1966, 10, 1⟩ then 502
  else 504

/-- Befund: Die Stufen der Übergangstabelle liegen zwischen 62 Jahren und 63 Jahren (744 bis 756 Monate) und zwischen 480 und 504 Monaten. -/
theorem korridor_stufen_zwischen (geb : Datum) :
    744 ≤ korridorAlterMonate geb ∧ korridorAlterMonate geb ≤ 756 ∧
    480 ≤ korridorDienstzeitMonate geb ∧ korridorDienstzeitMonate geb ≤ 504 := by
  unfold korridorAlterMonate korridorDienstzeitMonate
  repeat' split
  all_goals omega

/-- Befund: Grenzen der Tabelle auf beiden Seiten: Der letzte Tag eines Vierteljahres gehört noch zur Stufe, der Folgetag zur nächsten. -/
theorem korridor_stufen_grenzen :
    korridorAlterMonate ⟨1963, 12, 31⟩ = 744 ∧ korridorAlterMonate ⟨1964, 1, 1⟩ = 746 ∧
    korridorAlterMonate ⟨1964, 3, 31⟩ = 746 ∧ korridorAlterMonate ⟨1964, 4, 1⟩ = 748 ∧
    korridorAlterMonate ⟨1965, 3, 31⟩ = 754 ∧ korridorAlterMonate ⟨1965, 4, 1⟩ = 756 ∧
    korridorDienstzeitMonate ⟨1963, 12, 31⟩ = 480 ∧ korridorDienstzeitMonate ⟨1964, 1, 1⟩ = 482 ∧
    korridorDienstzeitMonate ⟨1966, 9, 30⟩ = 502 ∧ korridorDienstzeitMonate ⟨1966, 10, 1⟩ = 504 := by
  decide

/-- Der früheste Wirksamkeitsmonat nach einem Alter in Monaten: der Monat (Monatsindex) des Tages vor dem Tag, der `m` Monate nach der Geburt dieselbe Zahl trägt. -/
def fruehestensMonatMonate (geb : Datum) (m : Nat) : Nat := monatsindex (vortag (plusMonate geb m))

/-- § 15c Abs 3 BDG: Die erforderliche Gesamtdienstzeit der Korridorpension in Monaten: der Wert der Tabelle (`korridorDienstzeitMonate`, 504 für Geburten ab 1. 10. 1966)
    weniger die nicht ruhegenussfähigen Zeiten der Kindererziehung, je Kind höchstens sechs Monate. Die Liste enthält je Kind die Monate.

    @key p15c/abs3/satz1, p15c/abs3/satz2 -/
def korridorErforderlicheMonate (geb : Datum) (kindererziehungJeKind : List Nat) : Nat :=
  korridorDienstzeitMonate geb - (kindererziehungJeKind.map (fun m => min m 6)).sum

/-- Die Summe der auf sechs begrenzten Zeiten ist höchstens sechs mal die Zahl der Kinder. -/
theorem summe_begrenzt (l : List Nat) : (l.map (fun m => min m 6)).sum ≤ 6 * l.length := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have : min a 6 ≤ 6 := Nat.min_le_right _ _
    omega

/-- Befund: Die Korridorpension verlangt höchstens den Tabellenwert (höchstens 504 Monate), und bei `k` Kindern nie weniger als dieser Wert minus `6k`. -/
theorem korridor_erforderliche_monate_untergrenze (geb : Datum) (l : List Nat) :
    korridorDienstzeitMonate geb - 6 * l.length ≤ korridorErforderlicheMonate geb l ∧
    korridorErforderlicheMonate geb l ≤ korridorDienstzeitMonate geb ∧ korridorErforderlicheMonate geb l ≤ 504 := by
  have := summe_begrenzt l
  have h := (korridor_stufen_zwischen geb).2.2.2
  unfold korridorErforderlicheMonate
  omega

/-- § 15c Abs 1 BDG („Korridorpension“) mit § 243a: Prüfung der Erklärung (Alter und Dienstzeit nach der Tabelle, bei Geburten ab 1. 4. 1965 63 Jahre, ab 1. 10. 1966
    504 Monate, abzüglich Kindererziehung). Wirksamkeit vor dem 1. 1. 2026: frühere Fassung, nicht modelliert.
    § 15b Abs 4 bis 6 gilt sinngemäß (`wirksamMonat`, `widerrufWirksam`, `wirksamTrotzSuspendierung`).

    @key p15c/abs1, p15c/abs2 -/
def korridorpension (geb : Datum) (gesamtdienstzeit abgabe : Nat) (gewuenscht : Option Nat)
    (kindererziehungJeKind : List Nat) : Fruehpension :=
  let w := wirksamMonat abgabe gewuenscht true
  if w < monatsindex ⟨2026, 1, 1⟩ then .fruehereFassung
  else if 12 < w - abgabe then .erklaerungZuFrueh
  else if w < fruehestensMonatMonate geb (korridorAlterMonate geb) then .alterNochNichtErreicht
  else if gesamtdienstzeit < korridorErforderlicheMonate geb kindererziehungJeKind then
    .gesamtdienstzeitFehlt (korridorErforderlicheMonate geb kindererziehungJeKind - gesamtdienstzeit)
  else .wirksam w

/-- Befund: Der früheste Termin der Korridorpension liegt bei Geburt ab 1. 4. 1965 (63 Jahre) 24 Monate vor dem Übertritt nach § 13 (65), der der
    Schwerarbeitspension (60) 60 Monate davor; Beispiele für verschiedene Geburtstage (nicht 29. Februar). -/
theorem korridor_zwei_jahre_vor_65 :
    fruehestensMonatMonate ⟨1965, 6, 1⟩ (korridorAlterMonate ⟨1965, 6, 1⟩) + 24 = fruehestensMonat ⟨1965, 6, 1⟩ 65 ∧
    fruehestensMonatMonate ⟨1966, 5, 15⟩ (korridorAlterMonate ⟨1966, 5, 15⟩) + 24 = fruehestensMonat ⟨1966, 5, 15⟩ 65 ∧
    fruehestensMonatMonate ⟨1967, 12, 31⟩ (korridorAlterMonate ⟨1967, 12, 31⟩) + 24 = fruehestensMonat ⟨1967, 12, 31⟩ 65 ∧
    fruehestensMonat ⟨1962, 5, 15⟩ 60 + 60 = fruehestensMonat ⟨1962, 5, 15⟩ 65 ∧
    fruehestensMonat ⟨1962, 1, 1⟩ 60 + 60 = fruehestensMonat ⟨1962, 1, 1⟩ 65 := by
  decide

/-- Beispiele (Geburt 15. 5. 1964: nach der Tabelle 62 Jahre und 4 Monate, also Vollendung im September 2026, und 484 Monate Dienstzeit; Abgabe im Juni 2026):
    Korridorpension mit 484 Monaten wirksam mit Ablauf September 2026 (dritter Monat nach Abgabe). Mit 483 Monaten fehlt einer; mit einem Kind
    und 6 Monaten Kindererziehung genügen 478. Zu früh: Abgabe im Mai 2026 lässt das Alter noch nicht erreicht (Wirksamkeit August 2026, Vollendungsmonat
    ist September). Eine Erklärung 14 Monate vor dem Wunschtermin ist zu früh; eine Wirksamkeit vor 2026 ist nicht modelliert. Geburt 31. 12. 1963: 62 Jahre
    (Dezember 2025) und 480 Monate; Geburt 10. 3. 1967: 63 Jahre und 504 Monate. -/
example :
    let jun := monatsindex ⟨2026, 6, 1⟩
    let sep := monatsindex ⟨2026, 9, 1⟩
    korridorpension ⟨1964, 5, 15⟩ 484 jun none [] = .wirksam sep ∧
    korridorpension ⟨1964, 5, 15⟩ 483 jun none [] = .gesamtdienstzeitFehlt 1 ∧
    korridorpension ⟨1964, 5, 15⟩ 478 jun none [6] = .wirksam sep ∧
    korridorpension ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2026, 5, 1⟩) none [] = .alterNochNichtErreicht ∧
    korridorpension ⟨1964, 5, 15⟩ 484 jun (some (monatsindex ⟨2027, 8, 1⟩)) [] = .erklaerungZuFrueh ∧
    korridorpension ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2025, 6, 1⟩) none [] = .fruehereFassung ∧
    korridorpension ⟨1963, 12, 31⟩ 480 (monatsindex ⟨2025, 10, 1⟩) none [] = .wirksam (monatsindex ⟨2026, 1, 1⟩) ∧
    korridorpension ⟨1967, 3, 10⟩ 504 (monatsindex ⟨2029, 12, 1⟩) none [] = .wirksam (monatsindex ⟨2030, 3, 1⟩) ∧
    korridorpension ⟨1967, 3, 10⟩ 503 (monatsindex ⟨2029, 12, 1⟩) none [] = .gesamtdienstzeitFehlt 1 := by
  decide

/-- Beispiele der Schwerarbeitspension (alle Ausgänge): Geburt 15. 5. 1966, Vollendung des 60. Lebensjahres im Mai 2026;
    Abgabe im September 2026, Wirksamkeit mit Ablauf Dezember 2026 (dritter Monat nach Abgabe) bei festgestellten
    Schwerarbeitsmonaten, im März 2027 sonst. -/
example :
    let sep := monatsindex ⟨2026, 9, 1⟩
    let dez := monatsindex ⟨2026, 12, 1⟩
    let maerz := monatsindex ⟨2027, 3, 1⟩
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 sep none true false = .wirksam dez ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 sep none false false = .wirksam maerz ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 500 120 sep none true false = .gesamtdienstzeitFehlt 4 ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 100 sep none true false = .schwerarbeitFehlt 20 ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 (monatsindex ⟨2025, 11, 1⟩) none true false = .alterNochNichtErreicht ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 sep (some (monatsindex ⟨2027, 12, 1⟩)) true false = .erklaerungZuFrueh := by
  decide

/-- § 243a Z 1 und 2: jede Stufe der Übergangstabelle am letzten Tag davor und am ersten Tag danach. -/
theorem bdg_korridor_stufen_grenzen :
    korridorAlterMonate ⟨1963, 12, 31⟩ = 744 ∧ korridorAlterMonate ⟨1964, 1, 1⟩ = 746 ∧
    korridorDienstzeitMonate ⟨1963, 12, 31⟩ = 480 ∧ korridorDienstzeitMonate ⟨1964, 1, 1⟩ = 482 ∧
    korridorAlterMonate ⟨1964, 3, 31⟩ = 746 ∧ korridorAlterMonate ⟨1964, 4, 1⟩ = 748 ∧
    korridorDienstzeitMonate ⟨1964, 3, 31⟩ = 482 ∧ korridorDienstzeitMonate ⟨1964, 4, 1⟩ = 484 ∧
    korridorAlterMonate ⟨1964, 6, 30⟩ = 748 ∧ korridorAlterMonate ⟨1964, 7, 1⟩ = 750 ∧
    korridorDienstzeitMonate ⟨1964, 6, 30⟩ = 484 ∧ korridorDienstzeitMonate ⟨1964, 7, 1⟩ = 486 ∧
    korridorAlterMonate ⟨1964, 9, 30⟩ = 750 ∧ korridorAlterMonate ⟨1964, 10, 1⟩ = 752 ∧
    korridorDienstzeitMonate ⟨1964, 9, 30⟩ = 486 ∧ korridorDienstzeitMonate ⟨1964, 10, 1⟩ = 488 ∧
    korridorAlterMonate ⟨1964, 12, 31⟩ = 752 ∧ korridorAlterMonate ⟨1965, 1, 1⟩ = 754 ∧
    korridorDienstzeitMonate ⟨1964, 12, 31⟩ = 488 ∧ korridorDienstzeitMonate ⟨1965, 1, 1⟩ = 490 ∧
    korridorAlterMonate ⟨1965, 3, 31⟩ = 754 ∧ korridorAlterMonate ⟨1965, 4, 1⟩ = 756 ∧
    korridorDienstzeitMonate ⟨1965, 3, 31⟩ = 490 ∧ korridorDienstzeitMonate ⟨1965, 4, 1⟩ = 492 ∧
    korridorAlterMonate ⟨1965, 6, 30⟩ = 756 ∧ korridorAlterMonate ⟨1965, 7, 1⟩ = 756 ∧
    korridorDienstzeitMonate ⟨1965, 6, 30⟩ = 492 ∧ korridorDienstzeitMonate ⟨1965, 7, 1⟩ = 494 ∧
    korridorAlterMonate ⟨1965, 9, 30⟩ = 756 ∧ korridorAlterMonate ⟨1965, 10, 1⟩ = 756 ∧
    korridorDienstzeitMonate ⟨1965, 9, 30⟩ = 494 ∧ korridorDienstzeitMonate ⟨1965, 10, 1⟩ = 496 ∧
    korridorAlterMonate ⟨1965, 12, 31⟩ = 756 ∧ korridorAlterMonate ⟨1966, 1, 1⟩ = 756 ∧
    korridorDienstzeitMonate ⟨1965, 12, 31⟩ = 496 ∧ korridorDienstzeitMonate ⟨1966, 1, 1⟩ = 498 ∧
    korridorAlterMonate ⟨1966, 3, 31⟩ = 756 ∧ korridorAlterMonate ⟨1966, 4, 1⟩ = 756 ∧
    korridorDienstzeitMonate ⟨1966, 3, 31⟩ = 498 ∧ korridorDienstzeitMonate ⟨1966, 4, 1⟩ = 500 ∧
    korridorAlterMonate ⟨1966, 6, 30⟩ = 756 ∧ korridorAlterMonate ⟨1966, 7, 1⟩ = 756 ∧
    korridorDienstzeitMonate ⟨1966, 6, 30⟩ = 500 ∧ korridorDienstzeitMonate ⟨1966, 7, 1⟩ = 502 ∧
    korridorAlterMonate ⟨1966, 9, 30⟩ = 756 ∧ korridorAlterMonate ⟨1966, 10, 1⟩ = 756 ∧
    korridorDienstzeitMonate ⟨1966, 9, 30⟩ = 502 ∧ korridorDienstzeitMonate ⟨1966, 10, 1⟩ = 504 := by
  decide

/-- Grenzen der Schwerarbeits- und der Korridorpension: genau zwölf Monate vor dem Termin ist noch rechtzeitig, dreizehn
    nicht; im Monat der Vollendung des 60. Lebensjahres, mit 503 Monaten und 119 Schwerarbeitsmonaten; Wirksamkeit im
    Dezember 2025 fällt unter die frühere Fassung. -/
theorem bdg_pensionsgrenzen :
    let sep := monatsindex ⟨2026, 9, 1⟩
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 sep (some (sep + 12)) true false = .wirksam (sep + 12) ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 sep (some (sep + 13)) true false = .erklaerungZuFrueh ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 120 (monatsindex ⟨2026, 2, 1⟩) none true false = .wirksam (monatsindex ⟨2026, 5, 1⟩) ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 503 120 sep none true false = .gesamtdienstzeitFehlt 1 ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 504 119 sep none true false = .schwerarbeitFehlt 1 ∧
    korridorpension ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2026, 6, 1⟩) (some (monatsindex ⟨2027, 6, 1⟩)) [] =
      .wirksam (monatsindex ⟨2027, 6, 1⟩) ∧
    korridorpension ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2026, 6, 1⟩) (some (monatsindex ⟨2027, 7, 1⟩)) [] = .erklaerungZuFrueh ∧
    korridorpension ⟨1963, 12, 31⟩ 480 (monatsindex ⟨2025, 9, 1⟩) none [] = .fruehereFassung := by
  decide

/-- § 15b Abs 1 Satz 3: Wer die Voraussetzungen ab dem 60. Lebensjahr einmal erfüllt hat, verliert sie nicht, auch wenn
    bei späterer Wirksamkeit nur mehr 100 Schwerarbeitsmonate im Fenster liegen. Alter und Frist der Erklärung gelten trotzdem. -/
theorem bdg_schwerarbeit_gewahrt :
    let sep := monatsindex ⟨2026, 9, 1⟩
    schwerarbeitspension ⟨1966, 5, 15⟩ 510 100 sep none true true = .wirksam (sep + 3) ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 510 100 sep none true false = .schwerarbeitFehlt 20 ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 510 100 sep (some (sep + 13)) true true = .erklaerungZuFrueh ∧
    schwerarbeitspension ⟨1966, 5, 15⟩ 510 100 (monatsindex ⟨2025, 11, 1⟩) none true true = .alterNochNichtErreicht := by
  decide

/-- Monatsindex, Gleichstand zweier Verfahren und das Fenster von 240 Kalendermonaten der Schwerarbeit. -/
theorem bdg_zaehlweise_grenzen :
    monatsindex ⟨2027, 5, 1⟩ = 24328 ∧
    ruhestandsverfahrenRuht 100 100 false = none ∧
    schwerarbeitsmonate (List.replicate 241 15) = 240 := by
  decide +kernel

end AustrianLawLean.BDG.Ruhestand
