import AustrianLawLean.NRWO.Wahlbehoerden

/-!
# Nationalratswahl: Beschlüsse, Wahlleiter allein, Entschädigung, Wahlbeobachter (§§ 17, 18, 20, 20a NRWO 1992)

Fassung: RIS, geltende Fassungen am 28. Dezember 2026 (Gesetzesnummer `10001199`): § 17 (`NOR40250818`), § 18
(`NOR12013915`), § 20 (`NOR40250820`), § 20a (`NOR40250821`). Quelle aller Zitate: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

§ 17 Abs 1: „Die Wahlbehörden, ausgenommen die Sprengelwahlbehörden sowie die besonderen Wahlbehörden, sind
beschlussfähig, wenn der Vorsitzende oder sein Stellvertreter und wenigstens die Hälfte der gemäß § 15 für die
jeweilige Wahlbehörde bestellten Beisitzer anwesend sind.“

§ 18 Abs 1: „Wenn ungeachtet der ordnungsgemäßen Einberufung eine Wahlbehörde, insbesondere am Wahltag, nicht in
beschlußfähiger Anzahl zusammentritt oder während der Amtshandlung beschlußunfähig wird und die Dringlichkeit der
Amtshandlung einen Aufschub nicht zuläßt, hat der Wahlleiter die Amtshandlung selbständig durchzuführen.“

§ 18 Abs 3: „Außer in den Fällen der Abs. 1 und 2 sowie der §§ 15 Abs. 2, 42 Abs. 1 und 113 kann der Wahlleiter
unaufschiebbare Amtshandlungen vornehmen, zu deren Vornahme ihn die Wahlbehörde ausdrücklich ermächtigt hat.“

§ 20 Abs 1 Z 1: „33 Euro in einer örtlichen Wahlbehörde, in der das Wahllokal bis zu drei Stunden geöffnet ist, sowie
für eine Tätigkeit bis zu drei Stunden in einer besonderen Wahlbehörde;“

§§ 17 Abs 1 und 3 und 20 gelten in der Fassung des Wahlrechtsänderungsgesetzes 2023 seit 1. Jänner 2024 (§ 129
Abs 14). §§ 17 und 20a stimmen mit §§ 7 und 9a EuWO überein, § 20 mit § 9 EuWO bis auf Abs 1 Z 4: Die NRWO erfasst dort alle
Wahlbehörden außer den örtlichen, die EuWO nur die Bezirkswahlbehörden. Die Funktionen sind von dort übernommen
(`EuWO.Wahlbehoerden`), die Zusammensetzung ist nach § 15 NRWO.

## Rechtsprechung

* **VfGH WI6/2016** (ECLI:AT:VFGH:2016:WI6.2016, VfSlg 20071, 1. 7. 2016; zum BPräsWG, das § 18 NRWO sinngemäß
  anwendet): »Eine selbständige Vornahme von Amtshandlungen durch den Wahlleiter kommt gemäß §18 Abs1 NRWO nur dann in Betracht, wenn die Beisitzer und Ersatzbeisitzer ordnungsgemäß einberufen worden sind und die Dringlichkeit der Amtshandlung einen Aufschub nicht zulässt.«
  Eine Ermächtigung nach § 18 Abs 3 im Vorhinein »scheidet für jene Amtshandlungen aus, die unmittelbar der Sicherung der Wahlgrundsätze dienen«.
  Im Text der Entscheidung: Dringlich sind keine Amtshandlungen, für die das Gesetz einen späteren Zeitpunkt festlegt
  (dort die Briefwahlauszählung am Tag nach der Wahl).

Abfrage im VfGH zu ‚NRWO §17‘ (2 Treffer: WIII1/2019 zum Volksbegehrengesetz, WI6/2016) und ‚NRWO §18‘ (2 Treffer:
WI6/2016 und WI-1/70 zur NRWO 1970), 28. 12. 2026.

## Spannungen

**Wortlautfrage:** § 18 Abs 3 nennt die Ermächtigung ohne Einschränkung; der VfGH (WI6/2016, zum Bundespräsidentenwahlgesetz)
schließt sie für Handlungen aus, die unmittelbar der Sicherung der Wahlgrundsätze dienen. Die Funktion folgt dem.

## Nicht modelliert

* @nicht-modelliert 10001199/p18/abs1/satz2: Heranziehung von Vertrauensleuten „nach Möglichkeit“.
* @nicht-modelliert 10001199/p20/abs2/satz2: Rundung und Kundmachung; die Rundung steht in `EuWO.Wahlbehoerden.angepasst`.
* @nicht-modelliert 10001199/p20/abs4/satz2: § 7 AVG (Befangenheit).
* @nicht-modelliert 10001199/p20/abs4/satz3: Zuständigkeit des Landesverwaltungsgerichts.
* @nicht-modelliert 10001199/p20/abs5: Kostentragung.
* @nicht-modelliert 10001199/p20a/abs1: Einladung der OSZE („kann“).
* @nicht-modelliert 10001199/p20a/abs2: Rechtsstellung nach dem OSZE-Gesetz.
* @nicht-modelliert 10001199/p20a/abs3/satz1: Akkreditierung durch das Außenministerium; `akkreditiert` ist Eingabe.
* @nicht-modelliert 10001199/p20a/abs6: Unterstützung „im Rahmen ihrer Möglichkeiten“.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 18, 20, 20a NRWO 1992, VfGH WI6/2016 | `nrwo_keine_ermaechtigung_fuer_auszaehlung`, `nrwo_entschaedigung_grenzen`

namespace AustrianLawLean.NRWO.Beschluesse

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BPraesWG.Briefwahl (inkrafttreten)
open AustrianLawLean.EuWO.Wahlbehoerden (Art Lage Beobachter Befugnis)

/-! ## Beschlüsse (§ 17) -/

/-- § 17 Abs 1: Beschlussfähig? Vorsitz und bei Sprengel- und besonderen Wahlbehörden mindestens zwei, sonst mindestens
    die Hälfte der bestellten Beisitzer (`anwesend` sind die mitzählenden).
    @key 10001199/p17/abs1/satz1
    @key 10001199/p17/abs1/satz2 -/
def beschlussfaehig (wahltag : Nat) (art : Art) (vorsitz : Bool) (bestellt anwesend : Nat) : Option Bool :=
  EuWO.Wahlbehoerden.beschlussfaehig wahltag art vorsitz bestellt anwesend

theorem nrwo_beschlussfaehig_grenzen (w : Nat) (h : inkrafttreten ≤ w) :
    beschlussfaehig w .uebrige true 9 5 = some true ∧ beschlussfaehig w .uebrige true 9 4 = some false ∧
    beschlussfaehig w .sprengelOderBesondere true 3 2 = some true ∧
    beschlussfaehig w .sprengelOderBesondere true 3 1 = some false ∧
    beschlussfaehig w .uebrige false 9 9 = some false := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [beschlussfaehig, EuWO.Wahlbehoerden.beschlussfaehig, h']

/-- § 17 Abs 2: Stimmenmehrheit; der Vorsitzende stimmt nicht mit, bei Gleichstand gilt die Ansicht, der er beitritt.
    @key 10001199/p17/abs2/satz1
    @key 10001199/p17/abs2/satz2
    @key 10001199/p17/abs2/satz3 -/
def angenommen (ja nein : Nat) (vorsitzDafuer : Bool) : Bool :=
  EuWO.Wahlbehoerden.angenommen ja nein vorsitzDafuer

/-- § 17 Abs 3: Ein Ersatzbeisitzer zählt nur für einen verhinderten Beisitzer derselben Partei.
    @key 10001199/p17/abs3 -/
def ersatzZaehlt (vonDerselbenPartei beisitzerVerhindert : Bool) : Bool :=
  EuWO.Wahlbehoerden.ersatzZaehlt vonDerselbenPartei beisitzerVerhindert

/-! ## Selbstständiges Handeln des Wahlleiters (§ 18) -/

/-- § 18 Abs 1 bis 3 mit der Rechtsprechung: Darf oder muss der Wahlleiter allein handeln? Nach ordnungsgemäßer
    Einberufung bei Beschlussunfähigkeit und Unaufschiebbarkeit (Abs 1), ohne jede Vorschläge nach § 14 (Abs 2) oder
    mit ausdrücklicher Ermächtigung bei Unaufschiebbarkeit (Abs 3).
    Der VfGH (WI6/2016) verlangt für Abs 1 die ordnungsgemäße Einberufung (`einberufen`), lässt keine Dringlichkeit bei
    gesetzlich später festgesetzten Handlungen gelten (`spaeterFestgesetzt`) und keine Vorab-Ermächtigung für Handlungen,
    die unmittelbar die Wahlgrundsätze sichern (`sichertWahlgrundsaetze`).
    @key 10001199/p18/abs1/satz1
    @key 10001199/p18/abs2
    @key 10001199/p18/abs3 -/
def alleinHandeln (einberufen spaeterFestgesetzt : Bool) (sichertWahlgrundsaetze : Wertung) (l : Lage) : Wertung :=
  if l.keineVorschlaege then .ja
  else
    let beschlussunfaehig := l.beschlussunfaehig && einberufen && !spaeterFestgesetzt
    let ermaechtigung : Wertung := if l.ermaechtigt then sichertWahlgrundsaetze.nicht else .nein
    ((if beschlussunfaehig then .ja else .nein : Wertung).oder ermaechtigung).und l.unaufschiebbar

/-- Ohne Einberufung, bei später festgesetzter Zeit oder bei Vorab-Ermächtigung für die Auszählung handelt der
    Wahlleiter nicht allein. -/
theorem nrwo_keine_ermaechtigung_fuer_auszaehlung :
    alleinHandeln false false .ja ⟨true, .ja, false, false⟩ = .nein ∧
    alleinHandeln true true .ja ⟨true, .ja, false, false⟩ = .nein ∧
    alleinHandeln true false .ja ⟨false, .ja, false, true⟩ = .nein ∧
    alleinHandeln true false .nein ⟨false, .ja, false, true⟩ = .ja ∧
    alleinHandeln true false .offen ⟨false, .ja, false, true⟩ = .offen ∧
    alleinHandeln true false .ja ⟨true, .ja, false, false⟩ = .ja ∧
    alleinHandeln false false .ja ⟨false, .nein, true, false⟩ = .ja ∧
    alleinHandeln true false .nein ⟨true, .nein, false, false⟩ = .nein := by decide

/-! ## Entschädigung (§ 20) -/

/-- Wo das Mitglied tätig ist (§ 20 Abs 1). Dauern in Minuten. -/
inductive Taetigkeit where
  /-- Örtliche Wahlbehörde; `offen` ist die Öffnungsdauer des Wahllokals. -/
  | oertlich (offen : Nat)
  /-- Besondere Wahlbehörde; `dauer` ist die Dauer der Tätigkeit. -/
  | besondere (dauer : Nat)
  /-- Andere nicht örtliche Wahlbehörde (Bezirks-, Landes-, Bundeswahlbehörde), die Briefwahlkarten auswertet;
      `dauer` der Auswertung. -/
  | nichtOertlich (dauer : Nat)
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Z 1 bis 4: Grundbetrag in Cent für die am Wahltag sowie am ersten und vierten Tag danach in vollem
    Umfang ausgeübte Tätigkeit, ohne die Anpassung nach Abs 2. Z 4 gilt für alle Wahlbehörden außer den örtlichen
    (die Europawahlordnung nennt dort nur die Bezirkswahlbehörden; gerechnet wird mit ihrer Funktion). Auch
    Vertrauenspersonen (§ 15 Abs 4 letzter Satz).
    @key 10001199/p20/abs1 -/
def entschaedigung (wahltag : Nat) (t : Taetigkeit) (tagNachWahl : Nat) (vollerUmfang : Bool) : Option Nat :=
  EuWO.Wahlbehoerden.entschaedigung wahltag
    (match t with
      | .oertlich m => .oertlich m
      | .besondere m => .besondere m
      | .nichtOertlich m => .bezirk m) tagNachWahl vollerUmfang

theorem nrwo_entschaedigung_grenzen (w : Nat) (h : inkrafttreten ≤ w) :
    entschaedigung w (.oertlich 180) 0 true = some 3300 ∧ entschaedigung w (.oertlich 360) 0 true = some 6600 ∧
    entschaedigung w (.oertlich 361) 0 true = some 10000 ∧ entschaedigung w (.nichtOertlich 121) 1 true = some 5000 ∧
    entschaedigung w (.nichtOertlich 120) 1 true = none ∧ entschaedigung w (.oertlich 600) 2 true = none := by
  have h' : ¬ w < inkrafttreten := by omega
  simp [entschaedigung, EuWO.Wahlbehoerden.entschaedigung, EuWO.Wahlbehoerden.satzNachDauer, h']

/-- § 20 Abs 2 Satz 1: Anpassung mit dem Verbraucherpreisindex 2020 gegenüber Jänner 2024; bis einschließlich 10 %
    ändert sich nichts.
    @key 10001199/p20/abs2/satz1 -/
def angepasst (betrag basis neu : Nat) : Option Nat := EuWO.Wahlbehoerden.angepasst betrag basis neu

/-- § 20 Abs 3: Letzter Tag zur Veranlassung der Auszahlung (sechs Wochen nach dem Wahltag; § 123 ohne Hemmung).
    @key 10001199/p20/abs3 -/
def auszahlungBis (wahltag : Nat) : Option Nat := EuWO.Wahlbehoerden.auszahlungBis wahltag

/-- § 20 Abs 4 Satz 1: Feststellungsantrag bis drei Monate nach dem Wahltag.
    @key 10001199/p20/abs4/satz1 -/
def antragRechtzeitig (wahltag : Grundlagen.Datum) (tag : Nat) : Option Bool :=
  EuWO.Wahlbehoerden.antragRechtzeitig wahltag tag

/-- Die Nationalratswahl vom 29. September 2024: Auszahlung bis 10. November, Antrag bis 29. Dezember (ein Sonntag;
    kein Hinausschieben nach § 123). -/
theorem auszahlung_und_antrag_2024 :
    auszahlungBis (AVG.Fristen.tagNr 2024 9 29) = some (AVG.Fristen.tagNr 2024 11 10) ∧
    antragRechtzeitig ⟨2024, 9, 29⟩ (AVG.Fristen.tagNr 2024 12 29) = some true ∧
    antragRechtzeitig ⟨2024, 9, 29⟩ (AVG.Fristen.tagNr 2024 12 30) = some false := by decide

/-! ## Wahlbeobachter (§ 20a) -/

/-- § 20a Abs 4, 5 und 7: Wahlbeobachter haben die Befugnisse, Begleitpersonen begleiten nur, Einflussnahme ist
    untersagt.
    @key 10001199/p20a/abs4
    @key 10001199/p20a/abs5
    @key 10001199/p20a/abs7/satz1 -/
def darfSelbststaendig (wahltag : Nat) (p : Beobachter) (akkreditiert : Bool) (b : Befugnis) : Option Bool :=
  EuWO.Wahlbehoerden.darfSelbststaendig wahltag p akkreditiert b

/-- § 20a Abs 3 Satz 2 und 3: Die Daten bekommen die Wahlbehörden grundsätzlich bis zum 23. Tag nach dem Stichtag;
    spätere Übermittlung bleibt zulässig.
    @key 10001199/p20a/abs3/satz2
    @key 10001199/p20a/abs3/satz3 -/
def beobachterDatenBis (stichtag : Nat) : Nat := EuWO.Wahlbehoerden.beobachterDatenBis stichtag

/-- § 20a Abs 7 Satz 2 und Abs 8: Der Wahlleiter kann weisen, der Außenminister kann die Akkreditierung entziehen.
    @key 10001199/p20a/abs7/satz2
    @key 10001199/p20a/abs8 -/
def folgenMoeglich (zuwiderhandlung : Bool) : List String := EuWO.Wahlbehoerden.folgenMoeglich zuwiderhandlung

theorem beobachter_grenzen (w : Nat) (h : inkrafttreten ≤ w) :
    darfSelbststaendig w .wahlbeobachter true .niederschriften = some true ∧
    darfSelbststaendig w .begleitperson true .niederschriften = some false ∧
    darfSelbststaendig w .wahlbeobachter true .einflussnahme = some false ∧ beobachterDatenBis 100 = 123 ∧
    (folgenMoeglich true).length = 2 ∧ folgenMoeglich false = [] := by
  have h' : ¬ w < inkrafttreten := by omega
  refine ⟨?_, ?_, ?_, rfl, rfl, rfl⟩ <;>
    simp [darfSelbststaendig, EuWO.Wahlbehoerden.darfSelbststaendig, h'] <;> decide

theorem nrwo_beschluss_faelle : angenommen 3 3 true = true ∧ angenommen 3 3 false = false ∧
    ersatzZaehlt true true = true ∧ ersatzZaehlt false true = false ∧
    angepasst 3300 1000 1100 = some 3300 ∧ angepasst 3300 1000 1101 = some 3633 := by decide

/-- § 17 Abs 2: Einfache Mehrheit; bei Gleichstand entscheidet der Vorsitzende. -/
theorem nrwo_abstimmung_randfaelle :
    angenommen 5 3 false = true ∧ angenommen 3 5 true = false ∧ angenommen 4 4 true = true ∧
    angenommen 4 4 false = false := by decide

end AustrianLawLean.NRWO.Beschluesse
