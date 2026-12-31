import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Jagdgesetz 2000: ganzjährige Schonung, Abschussplan, Meldung und Strafen (§§ 36, 51, 52, 55, 57, 57a, 58, 59, 98)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 27. Dezember 2026. Kärntner Jagdgesetz 2000, Gesetzesnummer 20000013.
Dokumentnummern: § 36 (`LKT40004207`), § 51 (`LKT40020199`), § 52 (`LKT40015332`), § 55 (`LKT40012039`), § 57 (`LKT40020202`), § 57a (`LKT40015336`), § 58 (`LKT40020203`),
§ 59 (`LKT40020204`), § 98 (`LKT40020221`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 36 Abs 6:** „Das Jagdjahr läuft vom 1. Jänner bis 31. Dezember.“
* **§ 52 Abs 4 (Auszug):** „Eine solche Erlegung ist unverzüglich unter Darlegung der Gründe der Bezirksverwaltungsbehörde und dem
  Bezirksjägermeister anzuzeigen.“
* **§ 55 (Auszug):** „Das Erlegen und Fangen von Schalenwild – mit Ausnahme von Schwarzwild und Damwild – sowie von Auerhahnen und
  Birkhahnen unterliegt der Abschußplanung.“
* **§ 57 Abs 1 (Auszug):** „bis spätestens 1. März des Jagdjahres, mit dem die Geltungsdauer des Abschussplanes beginnt“
* **§ 57 Abs 3 (Auszug):** „Ein Abschussplan ist für die Dauer von zwei Jahren zu erlassen“
* **§ 57 Abs 7 (Auszug):** „Trägt der Zustellnachweis, mit dem der festgesetzte Abschussplan (Abs. 2) zugestellt werden soll, nicht ein Aufgabedatum bis einschließlich 28. April, so gilt nach dem 1. Mai der vom Jagdausübungsberechtigten
  beantragte Abschuss als durchzuführender Abschuss“
* **§ 57a Abs 3:** „In Freizonen (§ 55a Abs. 4) ist jedes Stück Rotwild unter Beachtung der festgelegten Schonzeiten zu erlegen oder zu
  fangen.“
* **§ 58 Abs 1 (Auszug):** „binnen einer Woche nach Maßgabe der Abs. 3 und 4 bekanntzugeben“
* **§ 98 Abs 2 (Auszug):** „mit Geldstrafe bis zu 1450 Euro zu bestrafen“
* **§ 98 Abs 3 (Auszug):** „ist der Täter mit einer Geldstrafe bis zu 2180 Euro zu bestrafen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 57, 58, 59 und 98 gelten in der gelesenen Fassung ab 18. März 2025, § 51 ab 18. März 2025, § 55 ab 1. März 2018, § 52 und § 57a ab
23. Jänner 2021. Vorher `none`. Die Fassung vom 17. März 2025 hatte in § 58 eine Meldung an den Hegeringleiter und in § 51 Verordnungen
für zwei Jahre; beides ist nicht modelliert. Die Übergangsregeln der Anlage 1 wurden gelesen; keine ändert heute ein Ergebnis dieses Moduls (eine Regel schiebt § 58 Abs 3 und 4
um ein Jahr auf, beide sind nicht modelliert).

## Rechtsprechung

Abgefragt am 27. 12. 2026 (VwGH, Rechtssätze, Norm „JagdG Krnt 2000 §57“: 10 Treffer, „§58“: 1, „§98“: 7).
* **VwGH Ra 2022/03/0208** (4. 10. 2023, ECLI:AT:VWGH:2023:RA2022030208.L03): Der tatsächliche Wildstand ist maßgebende Grundlage des
  Abschussplans; eine bestimmte Erhebungsmethode verlangt das Gesetz nicht. Die Höhe der Zahl ist hier Eingabe.
* **VwGH Ro 2016/03/0005** (20. 12. 2017, ECLI:AT:VWGH:2017:RO2016030005.J04): Die Abschussfestsetzung hängt von den Umständen des
  Einzelfalls ab. Quelle, kein eigener Satz.

## Befunde

* **Verspätete Zustellung (`zustellung_grenze`):** Trägt der Zustellnachweis kein Aufgabedatum bis einschließlich 28. April, gilt nach
  dem 1. Mai der beantragte Abschuss, gleich was der Bescheid festsetzt.
* **Ganzjährige Schonung (`ganzjaehrig_beispiele`):** § 51 Abs 1 zählt die Arten im Gesetz auf; Stockente, Graugans, Saatgans und Kanadagans
  sind nicht darunter.

## Nicht modelliert

* Die Schonzeiten der Durchführungsverordnung (§ 6). Ihre Änderung durch LGBl. Nr. 73/2026 (kundgemacht am 19. November
  2026: Saatgans, Nilgans, Rackelhuhn, Damwild, Muffelwild) berührt daher keine Funktion dieser Datei.
* § 52 außer der Anzeige nach Abs 4 (Ausnahmen), § 55a und § 56 (wildökologischer Raumplan, Abschussrichtlinien), § 57b, § 72.
* Die übrigen Stellen der gelesenen Paragraphen sind unten mit Grund genannt.

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000013/p51/abs2: Schonzeiten durch Verordnung.
* @nicht-modelliert 20000013/p51/abs3: Verlängerung der Schonzeiten durch Verordnung.
* @nicht-modelliert 20000013/p51/abs4: Verlängerung, Verkürzung und Aufhebung durch Verordnung.
* @nicht-modelliert 20000013/p51/abs4a: Ausnahmen für geschontes Wild durch Verordnung.
* @nicht-modelliert 20000013/p51/abs5: Außerkraftsetzen von Schonzeiten durch Verordnung.
* @nicht-modelliert 20000013/p51/abs5a: Grenznahe Jagdgebiete, Verordnung.
* @nicht-modelliert 20000013/p51/abs7: Grundsatz für die Verordnungserlassung.
* @nicht-modelliert 20000013/p57/abs2: Festsetzung durch den Bezirksjägermeister (Wertung); die Zustellung steht in `durchzufuehrend`.
* @nicht-modelliert 20000013/p57/abs4: Inhalt des Abschussplans.
* @nicht-modelliert 20000013/p57/abs5/satz1: Stellungnahme oder Verzicht des Verpächters als Beilage zum Antrag.
* @nicht-modelliert 20000013/p57/abs5/s1/satz1: Sitzung des Jagdverwaltungsbeirats.
* @nicht-modelliert 20000013/p57/abs5/s1/satz2: Abgabe der Stellungnahme; die Frist steht im folgenden Satzteil.
* @nicht-modelliert 20000013/p57/abs5/s1/satz4: Kenntnisgabe an den Bezirksjagdbeirat.
* @nicht-modelliert 20000013/p36/abs1: Jagdkartenpflicht; siehe `KtnJG.Jagdkarte`.
* @nicht-modelliert 20000013/p36/abs2: Beizjagd-Vermerk.
* @nicht-modelliert 20000013/p36/abs3: Jagdkarte Minderjähriger; siehe `KtnJG.Jagdkarte`.
* @nicht-modelliert 20000013/p36/abs4: Mitführpflicht.
* @nicht-modelliert 20000013/p36/abs5: Ausnahme für Maßnahmen nach § 15 Abs 6.
* @nicht-modelliert 20000013/p52/abs1: Ausnahmen durch die Landesregierung (Ermessen).
* @nicht-modelliert 20000013/p52/abs2: Freigabe von Einzelstücken durch Bescheid (Ermessen).
* @nicht-modelliert 20000013/p52/abs2a: Zusatzbedingungen für diese Freigabe.
* @nicht-modelliert 20000013/p52/abs3: Bewilligung zum Sammeln von Eiern (Ermessen).
* @nicht-modelliert 20000013/p52/abs3a: Auflagen zu solchen Bewilligungen.
* @nicht-modelliert 20000013/p52/abs4/satz3: Nichtanrechnung einer Erlegung in der Schonzeit und gesonderter Ausweis.
* @nicht-modelliert 20000013/p52/abs4/satz4: Vorlage an den Hegeringleiter (ohne Frist).
* @nicht-modelliert 20000013/p52/abs4/satz5: Vorlage an die Bezirksverwaltungsbehörde auf Verlangen.
* @nicht-modelliert 20000013/p52/abs5: Ermessensmaßstäbe für Abs 1 bis 3.
* @nicht-modelliert 20000013/p57/abs6: Absehen von einem Plan (Ermessen).
* @nicht-modelliert 20000013/p57/abs8: Sammelfreigabe in mehreren Plänen.
* @nicht-modelliert 20000013/p57/abs9a: Neufestsetzung bei Änderung der Jagdfläche (Wertung).
* @nicht-modelliert 20000013/p57/abs10: Kenntnisgabe an Jagdschutzorgane; die Strafbarkeit steht in `uebertretung`.
* @nicht-modelliert 20000013/p57/abs11: Verordnung über Vordrucke.
* @nicht-modelliert 20000013/p57/abs12: Festsetzung wegen Waldgefährdung durch die Landesregierung (Wertung).
* @nicht-modelliert 20000013/p57a/abs2: Bescheid bei einseitiger Erfüllung (Wertung).
* @nicht-modelliert 20000013/p58/abs3: Meldeweg über das Jagdinformationssystem.
* @nicht-modelliert 20000013/p58/abs4: Meldung bei technischem Ausfall und Weiterleitung durch den Hegeringleiter.
* @nicht-modelliert 20000013/p59/abs2: Elektronische Führung oder Vordruck.
* @nicht-modelliert 20000013/p59/abs3: Aufbewahrung und Einsicht.
* @nicht-modelliert 20000013/p59/abs5: Wildnachweisung des Bezirksjägermeisters.
* @nicht-modelliert 20000013/p59/abs6: Verwendung der Daten.
* @nicht-modelliert 20000013/p98/abs5: Strafbarkeit des Versuchs; Versuchsbegriff des VStG nicht modelliert.
* @nicht-modelliert 20000013/p98/abs6: Mitteilung an die Jägerschaft.
-/

-- Modultabelle: §§ 36, 51, 52, 55, 57, 57a, 58, 59 und 98 Kärntner Jagdgesetz 2000: ganzjährig geschontes Wild, krankes Wild, Abschussplanfristen, Zustellung bis 28. April, Abschussmeldung, Strafrahmen | `zustellung_grenze`, `ganzjaehrig_beispiele`

namespace AustrianLawLean.KtnJG.Abschuss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

def giltAb (von d : Datum) : Bool := Datum.le von d

/-! ## Schonung (§ 51) -/

/-- Wildarten, soweit § 51 Abs 1 sie nennt; `andere` sind alle übrigen. -/
inductive Wildart where
  | steinwild | baer | wolf | mauswiesel | fischotter | luchs | wildkatze | biber
  | auerhenne | birkhenne | haselhenne | alpenschneehuhn | steinhuhn | wachtel | wacholderdrossel
  | graureiher | haubentaucher | bekassine
  /-- Wildenten ohne die in § 51 Abs 1 ausgenommenen Arten. -/
  | andereWildente
  | stockente | krickente | pfeifente | schnatterente | spiessente | loeffelente | tafelente | reiherente | knaekente
  /-- Wildgänse ohne Grau-, Saat- und Kanadagans. -/
  | andereWildgans
  | graugans | saatgans | kanadagans
  | hohltaube | kolkrabe | taggreifvogel | eule | aaskraehe | eichelhaeher | elster
  | andere
  deriving DecidableEq, Repr

/-- § 51 Abs 1: Ist die Art nach dem Gesetz während des ganzen Jahres zu schonen? Die Verordnung nach Abs 4a kann das für einzelne
    Federwild- und Raubtierarten aufheben (nicht erfasst). `none` vor dem 18. März 2025.
    @key 20000013/p51/abs1 -/
def ganzjaehrigGeschont (d : Datum) (a : Wildart) : Option Bool :=
  if ¬ giltAb ⟨2025, 3, 18⟩ d then none
  else some <|
    match a with
    | .stockente | .krickente | .pfeifente | .schnatterente | .spiessente | .loeffelente | .tafelente | .reiherente | .knaekente
    | .graugans | .saatgans | .kanadagans | .andere => false
    | _ => true

/-- § 51 Abs 6: Verstoß gegen die Schonung. `inSchonzeit`: Tag in der verordneten Schonzeit; `ausnahme`: Fall der §§ 52 oder 72, nach
    dem Alm- und Weideschutzgesetz, Freihaltung nach § 72a (nicht für tragende Tiere) oder eine Verordnung nach § 51 Abs 4, 4a oder 5,
    die die Schonzeit aufhebt oder verkürzt. `none` vor dem 18. März 2025.
    @key 20000013/p51/abs6 -/
def schonVerstoss (d : Datum) (a : Wildart) (inSchonzeit ausnahme : Bool) : Option Bool :=
  (ganzjaehrigGeschont d a).map (fun g => (g || inSchonzeit) && !ausnahme)

/-! ## Krankes Wild (§ 52 Abs 4) -/

/-- Wem die Erlegung kranken Wildes anzuzeigen ist. -/
inductive Anzeigestelle where
  | bezirksverwaltungsbehoerde
  | bezirksjaegermeister
  deriving DecidableEq, Repr

/-- § 52 Abs 4 Satz 2: Wem ist die Erlegung nach Abs 4 unverzüglich unter Darlegung der Gründe anzuzeigen? Der
    Bezirksverwaltungsbehörde und dem Bezirksjägermeister. Die Pflicht zum Erlegen (Satz 1) trifft die jagdliche Ausübung; wer kein
    Jagdrecht hat, erhält daraus keines. `none` vor dem 23. Jänner 2021.
    @key 20000013/p52/abs4/satz2 -/
def notfallAnzeigeStellen (d : Datum) : Option (List Anzeigestelle) :=
  if ¬ giltAb ⟨2021, 1, 23⟩ d then none else some [.bezirksverwaltungsbehoerde, .bezirksjaegermeister]

/-! ## Abschussplan (§§ 55, 57, 57a) -/

/-- § 55: Unterliegt das Wild der Abschussplanung? `schalenwild` ohne `schwarzOderDam`, sowie Auer- und Birkhahnen; die
    Landesregierung kann weitere Arten dazunehmen. `none` vor dem 1. März 2018.
    @key 20000013/p55/t1 -/
def planpflichtig (d : Datum) (schalenwild schwarzOderDam auerOderBirkhahn durchVerordnung : Bool) : Option Bool :=
  if ¬ giltAb ⟨2018, 3, 1⟩ d then none
  else some ((schalenwild && !schwarzOderDam) || auerOderBirkhahn || durchVerordnung)

/-- § 57 Abs 1 Satz 1: Antrag des Jagdausübungsberechtigten bis 1. März an den Hegeringleiter. Ob das Ende an einem freien Tag rückt, ist
    offen. `none` vor dem 18. März 2025.
    @key 20000013/p57/abs1/satz1 -/
def antragRechtzeitig (jahr : Nat) (bekannt : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2025, 3, 18⟩ bekannt then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 3, 1⟩ bekannt)

/-- § 57 Abs 1 Satz 2: Der Hegeringleiter hat den beantragten Plan mit Stellungnahme bis 15. März dem Bezirksjägermeister zu übermitteln.
    `none` vor dem 18. März 2025.
    @key 20000013/p57/abs1/satz2 -/
def weiterleitungRechtzeitig (jahr : Nat) (uebermittelt : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2025, 3, 18⟩ uebermittelt then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 3, 15⟩ uebermittelt)

/-- § 57 Abs 5 (verpachtete Gemeindejagd): Vorlage des beantragten Abschussplans samt Darstellungen an den Jagdverwaltungsbeirat bis
    15. März. `none` vor dem 18. März 2025.
    @key 20000013/p57/abs5/satz2
    @key 20000013/p57/abs5/z1
    @key 20000013/p57/abs5/z2
    @key 20000013/p57/abs5/z3 -/
def beiratVorlageRechtzeitig (jahr : Nat) (uebermittelt : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2025, 3, 18⟩ uebermittelt then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 3, 15⟩ uebermittelt)

/-- § 57 Abs 5 (verpachtete Gemeindejagd): Gilt die Zustimmung des Jagdverwaltungsbeirats als erteilt, weil bis 1. April keine
    Stellungnahme beim Bezirksjägermeister eingelangt ist? `eingelangt = none`: keine bis `stichtag`. Vor Ablauf der Frist `nein`, am
    Ende offen, solange das Ende offen ist. `none` vor dem 18. März 2025.
    @key 20000013/p57/abs5/s1/satz3 -/
def beiratZustimmungFingiert (jahr : Nat) (eingelangt : Option Datum) (stichtag : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2025, 3, 18⟩ stichtag then none
  else some <|
    let abgelaufen := (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 1⟩ stichtag).nicht
    match eingelangt with
    | none => abgelaufen
    | some t => abgelaufen.und (rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 1⟩ t).nicht

/-- § 57 Abs 3: Geltungsdauer zwei Jahre ab dem Jagdjahr des Beginns; das Jagdjahr ist nach § 36 Abs 6 das Kalenderjahr.
    @key 20000013/p36/abs6
    @key 20000013/p57/abs3 -/
def geltungsJahre (beginnJahr : Nat) : List Nat := [beginnJahr, beginnJahr + 1]

/-- § 57 Abs 7: Welcher Abschuss gilt nach dem 1. Mai? Trägt der Zustellnachweis ein Aufgabedatum bis einschließlich 28. April, der
    festgesetzte, sonst der beantragte. `aufgabe = none`: kein Aufgabedatum. Vorausgesetzt ist ein Antrag nach Abs 1. `none`, wenn der 28. April des Jahres vor dem 18. März 2025 liegt.
    @key 20000013/p57/abs7 -/
def durchzufuehrend (jahr : Nat) (aufgabe : Option Datum) (beantragt festgesetzt : Nat) : Option Nat :=
  if ¬ giltAb ⟨2025, 3, 18⟩ ⟨jahr, 4, 28⟩ then none
  else some <|
    match aufgabe with
    | some t => if Datum.le t ⟨jahr, 4, 28⟩ then festgesetzt else beantragt
    | none => beantragt

/-- § 57 Abs 9: Wurde Beschwerde erhoben, gilt bis zur rechtskräftigen Entscheidung der Rahmen des angefochtenen Bescheides.
    Ohne Beschwerde sagt Abs 9 nichts (`none`); ebenso vor dem 18. März 2025.
    @key 20000013/p57/abs9 -/
def rahmenBeiBeschwerde (d : Datum) (beschwerdeOffen : Bool) (angefochtenerAbschuss : Nat) : Option Nat :=
  if ¬ giltAb ⟨2025, 3, 18⟩ d ∨ !beschwerdeOffen then none else some angefochtenerAbschuss

/-- § 57a Abs 1 und 3: Darf planpflichtiges Wild erlegt werden? Im Rahmen des Abschussplans, in der Freizone beim Rotwild jedes Stück
    (unter Beachtung der Schonzeit, die hier nicht geprüft ist); außerdem mit einer Erlaubnis zum zusätzlichen Abschuss nach § 57b
    (`zusatzErlaubnis`), krankes, verletzt leidendes oder seuchenverdächtiges Wild auch über den Plan hinaus (§ 52 Abs 4, `notfall`;
    die Anzeigepflicht danach ist nicht erfasst), oder auf Grund eines Abschussauftrags nach § 72 oder einer Freihaltung nach § 72a (`auftrag`). `false` heißt
    nur: nach § 57a Abs 1 nicht gedeckt; `true` heißt nicht, dass der Abschuss auch sonst erlaubt ist. Die Einschränkung durch Bescheid nach Abs 2 ist nicht erfasst. `none` vor dem 23. Jänner 2021.
    @key 20000013/p52/abs4/satz1
    @key 20000013/p57a/abs1
    @key 20000013/p57a/abs3 -/
def vomAbschussrechtGedeckt (d : Datum) (imPlan rotwildInFreizone zusatzErlaubnis auftrag notfall : Bool) : Option Bool :=
  if ¬ giltAb ⟨2021, 1, 23⟩ d then none else some (imPlan || rotwildInFreizone || zusatzErlaubnis || auftrag || notfall)

/-! ## Meldung und Abschussliste (§§ 58, 59) -/

/-- § 58 Abs 1: Ist eine Abschussmeldung zu erstatten? Planpflichtiges Wild, Schwarzwild oder Damwild; auch Fallwild. `none` vor
    dem 18. März 2025.
    @key 20000013/p58/abs1 -/
def meldepflichtig (d : Datum) (planpflicht schwarzOderDam : Bool) : Option Bool :=
  if ¬ giltAb ⟨2025, 3, 18⟩ d then none else some (planpflicht || schwarzOderDam)

/-- § 58 Abs 1 und 2 (`none` für eine Meldung vor der Erlegung): Frist eine Woche; bei zusätzlicher Erlaubnis für mehrere Jagdgebiete unverzüglich (am selben Tag ja,
    später offen, nach Ablauf der Wochenfrist nein). `none` vor dem 18. März 2025.
    @key 20000013/p58/abs1
    @key 20000013/p58/abs2 -/
def meldungRechtzeitig (erlegt gemeldet : Datum) (zusatzErlaubnis : Bool) : Option Wertung :=
  if ¬ giltAb ⟨2025, 3, 18⟩ erlegt ∨ Datum.lt gemeldet erlegt then none
  else some <|
    if zusatzErlaubnis then
      (if gemeldet = erlegt then ja else (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage erlegt 7) gemeldet).und offen)
    else rechtzeitigMitOderOhneVerschiebung (Datum.plusTage erlegt 7) gemeldet

/-- § 59 Abs 1: Eintrag in die Abschussliste: bei planpflichtigem Wild, Schwarz- und Damwild unverzüglich, bei dem übrigen Wild am
    Ende des Jagdjahres. `none` vor dem 18. März 2025.
    @key 20000013/p59/abs1 -/
def unverzueglichEintragen (d : Datum) (planpflicht schwarzOderDam : Bool) : Option Bool :=
  meldepflichtig d planpflicht schwarzOderDam

/-- § 59 Abs 4: Die Abschussliste ist mit dem Jagdjahr abzuschließen und bis 15. Jänner des folgenden Jahres dem Hegeringleiter zu
    übermitteln. Das Jagdjahr ist nach § 36 Abs 6 das Kalenderjahr. Ob das Ende an einem freien Tag rückt, ist offen. `none` vor dem
    18. März 2025.
    @key 20000013/p59/abs4 -/
def listeRechtzeitig (jahr : Nat) (uebermittelt : Datum) : Option Wertung :=
  if ¬ giltAb ⟨2025, 3, 18⟩ uebermittelt then none
  else some (rechtzeitigMitOderOhneVerschiebung ⟨jahr + 1, 1, 15⟩ uebermittelt)

/-! ## Strafen (§ 98) -/

/-- Pflichten der in diesem Modul und in `KtnJG.Verbote` gelesenen Paragraphen. -/
inductive Pflicht where
  | schonung        -- § 51 Abs 6
  | planAntrag      -- § 57 Abs 1 und 4 (Z 19)
  | rahmenBeschwerde -- § 57 Abs 9
  | planKenntnis    -- § 57 Abs 10 (Z 19a)
  | planErlegung    -- § 57a Abs 1 und 3
  | meldung         -- § 58 Abs 1 und 2
  | abschussliste   -- § 59 Abs 1, 3 und 4
  | listeElektronisch -- § 59 Abs 2
  | jagdverbot      -- § 68 Abs 1 bis 1b
  deriving DecidableEq, Repr

/-- § 98 Abs 1 Z 1, 19 und 19a: Ist die Verletzung der Pflicht eine Verwaltungsübertretung nach diesen Ziffern? `none` vor dem
    18. März 2025.
    @key 20000013/p98/abs1 -/
def uebertretung (d : Datum) (p : Pflicht) : Option Bool :=
  if ¬ giltAb ⟨2025, 3, 18⟩ d then none else some (p != .listeElektronisch)

/-- § 98 Abs 2 und 3: Höchste Geldstrafe in Euro. `none` vor dem 18. März 2025.
    @key 20000013/p98/abs2
    @key 20000013/p98/abs3 -/
def hoechststrafeEuro (d : Datum) (erschwerend : Bool) : Option Nat :=
  if ¬ giltAb ⟨2025, 3, 18⟩ d then none else some (if erschwerend then 2180 else 1450)

/-- § 98 Abs 4: Höchste Dauer des Jagdkartenverlusts in Jahren. `none` vor dem 18. März 2025.
    @key 20000013/p98/abs4 -/
def kartenverlustJahre (d : Datum) : Option Nat :=
  if ¬ giltAb ⟨2025, 3, 18⟩ d then none else some 5

/-! ## Sätze -/

theorem zustellung_grenze :
    durchzufuehrend 2026 (some ⟨2026, 4, 28⟩) 10 14 = some 14 ∧ durchzufuehrend 2026 (some ⟨2026, 4, 29⟩) 10 14 = some 10 ∧
    durchzufuehrend 2026 none 10 14 = some 10 ∧ durchzufuehrend 2024 none 10 14 = none := by decide

theorem ganzjaehrig_beispiele :
    ganzjaehrigGeschont ⟨2026, 1, 1⟩ .wolf = some true ∧ ganzjaehrigGeschont ⟨2026, 1, 1⟩ .andereWildente = some true ∧
    ganzjaehrigGeschont ⟨2026, 1, 1⟩ .stockente = some false ∧ ganzjaehrigGeschont ⟨2026, 1, 1⟩ .graugans = some false ∧
    ganzjaehrigGeschont ⟨2025, 3, 17⟩ .wolf = none ∧ schonVerstoss ⟨2026, 1, 1⟩ .wolf false true = some false ∧
    schonVerstoss ⟨2026, 1, 1⟩ .stockente false false = some false ∧ schonVerstoss ⟨2026, 1, 1⟩ .stockente true false = some true := by
  decide

theorem plan_beispiele_ktn :
    planpflichtig ⟨2026, 1, 1⟩ true false false false = some true ∧ planpflichtig ⟨2026, 1, 1⟩ true true false false = some false ∧
    planpflichtig ⟨2026, 1, 1⟩ false false true false = some true ∧ geltungsJahre 2027 = [2027, 2028] ∧
    antragRechtzeitig 2026 ⟨2026, 3, 1⟩ = some ja ∧ antragRechtzeitig 2026 ⟨2026, 3, 3⟩ = some nein ∧
    vomAbschussrechtGedeckt ⟨2026, 1, 1⟩ false true false false false = some true ∧ vomAbschussrechtGedeckt ⟨2026, 1, 1⟩ false false false false false = some false ∧
    vomAbschussrechtGedeckt ⟨2026, 1, 1⟩ false false true false false = some true ∧
    vomAbschussrechtGedeckt ⟨2026, 1, 1⟩ false false false false true = some true ∧
    vomAbschussrechtGedeckt ⟨2026, 1, 1⟩ false false false true false = some true := by
  decide +kernel

/-- Der 1. März 2026 ist ein Sonntag: am Montag, 2. März, ist der Antrag nach der einen Lesart noch rechtzeitig. -/
theorem antrag_sonntag : antragRechtzeitig 2026 ⟨2026, 3, 2⟩ = some offen := by decide +kernel

theorem meldung_beispiele_ktn :
    meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 8⟩ false = some ja ∧ meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 9⟩ false = some nein ∧
    meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ true = some ja ∧ meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 2⟩ true = some offen ∧
    meldungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 9⟩ true = some nein ∧
    meldepflichtig ⟨2026, 9, 1⟩ false true = some true ∧ meldepflichtig ⟨2026, 9, 1⟩ false false = some false ∧
    unverzueglichEintragen ⟨2026, 9, 1⟩ true false = some true := by decide +kernel

theorem weiterleitung_beispiele_ktn :
    weiterleitungRechtzeitig 2026 ⟨2026, 3, 13⟩ = some ja ∧ weiterleitungRechtzeitig 2026 ⟨2026, 3, 17⟩ = some nein ∧
    beiratVorlageRechtzeitig 2026 ⟨2026, 3, 13⟩ = some ja ∧ beiratZustimmungFingiert 2026 none ⟨2026, 4, 1⟩ = some nein ∧
    beiratZustimmungFingiert 2026 none ⟨2026, 4, 3⟩ = some ja ∧ beiratZustimmungFingiert 2026 (some ⟨2026, 3, 30⟩) ⟨2026, 4, 3⟩ = some nein ∧
    notfallAnzeigeStellen ⟨2026, 5, 1⟩ = some [.bezirksverwaltungsbehoerde, .bezirksjaegermeister] ∧
    weiterleitungRechtzeitig 2027 ⟨2027, 3, 15⟩ = some ja ∧
    weiterleitungRechtzeitig 2027 ⟨2027, 3, 16⟩ = some nein ∧
    beiratVorlageRechtzeitig 2027 ⟨2027, 3, 15⟩ = some ja ∧
    beiratVorlageRechtzeitig 2027 ⟨2027, 3, 16⟩ = some nein ∧
    beiratZustimmungFingiert 2027 none ⟨2027, 4, 1⟩ = some nein ∧
    beiratZustimmungFingiert 2027 none ⟨2027, 4, 2⟩ = some ja ∧
    beiratZustimmungFingiert 2027 (some ⟨2027, 4, 1⟩) ⟨2027, 4, 5⟩ = some nein ∧
    beiratZustimmungFingiert 2027 (some ⟨2027, 4, 2⟩) ⟨2027, 4, 5⟩ = some ja := by decide +kernel

theorem liste_frist :
    listeRechtzeitig 2026 ⟨2027, 1, 15⟩ = some ja ∧ listeRechtzeitig 2026 ⟨2027, 1, 19⟩ = some nein := by decide +kernel

theorem beschwerde_rahmen :
    rahmenBeiBeschwerde ⟨2026, 9, 1⟩ true 7 = some 7 ∧ rahmenBeiBeschwerde ⟨2026, 9, 1⟩ false 7 = none := by decide

theorem uebertretung_beispiele_ktn :
    uebertretung ⟨2026, 1, 1⟩ .meldung = some true ∧ uebertretung ⟨2026, 1, 1⟩ .listeElektronisch = some false ∧
    uebertretung ⟨2025, 3, 17⟩ .meldung = none := by decide

theorem strafe_beispiele_ktn :
    hoechststrafeEuro ⟨2026, 1, 1⟩ false = some 1450 ∧ hoechststrafeEuro ⟨2026, 1, 1⟩ true = some 2180 ∧
    kartenverlustJahre ⟨2026, 1, 1⟩ = some 5 ∧ kartenverlustJahre ⟨2025, 3, 17⟩ = none := by decide

end AustrianLawLean.KtnJG.Abschuss
