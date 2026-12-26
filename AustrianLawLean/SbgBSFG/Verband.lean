import AustrianLawLean.SbgBSFG.Befugnis
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Bergsportführergesetz: Verzeichnis, Bergsportführerverband, Disziplinarrecht und Aufsicht (§§ 16 bis 29)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20000715`, Fassung vom 26. Dezember 2026 (Abruf). § 16 (`LSB40012275`),
§ 17 (`LSB40012276`), § 18 (`LSB40019491`), § 21 (`LSB40012280`), § 22 (`LSB40012281`), § 23
(`LSB40012282`), § 26 (`LSB40012285`), § 27 (`LSB40015807`), § 28 (`LSB40012287`), § 29 (`LSB40012288`).

## Geltungsbeginn

Das Gesetz trat am 1. April 2011 in Kraft (§ 32 Abs 1); jede Funktion mit Stichtag antwortet davor mit `none`. Die Fassung vom 1. Mai 2011
(verglichen am 26. Dezember 2026) lautet in den §§ 16, 17, 20 bis 23, 26, 28 und 29 gleich. § 18 Abs 4 nennt seit LGBl Nr 35/2017
das BQ-AnerG statt des S.BAG, § 18 Abs 2 Satz 2 über das Recht auf Selbstverwaltung kam mit LGBl Nr 15/2012 (1. März 2012) und wird
nicht modelliert. § 27 Abs 2 und 3 blieben gleich; Abs 4 (Berufung an den Unabhängigen Verwaltungssenat) entfiel mit LGBl
Nr 106/2013.

## Wortlaut

* **§ 18 Abs 4:** „Bergsportführer, denen die Befugnis wegen des Verlustes der österreichischen Staatsbürgerschaft oder der
  Staatsangehörigkeit im Sinn des § 1 Abs 2 BQ-AnerG oder wegen des Verlustes der gesundheitlichen Eignung entzogen worden ist oder
  die auf ihre Befugnis verzichtet haben, können auf ihren Antrag als freiwillige Mitglieder in den Bergsportführerverband
  aufgenommen werden.“
* **§ 18 Abs 6 Satz 3:** „Alle Beitragspflichtigen haben einen Mitgliedsbeitrag in gleicher Höhe zu entrichten; die Höhe darf 25% des
  empfohlenen Tagsatzes eines Berg- und Schiführers nicht unterschreiten.“
* **§ 21 Abs 4 Sätze 1 und 2:** „Die Vollversammlung ist beschlussfähig, wenn alle Mitglieder ordnungsgemäß eingeladen worden sind und
  mindestens die Hälfte von ihnen, darunter der Präsident oder der Vizepräsident, anwesend ist. Eine halbe Stunde nach dem in der
  Einladung festgesetzten Beginn ist die Vollversammlung unabhängig von der Anzahl der anwesenden Mitglieder beschlussfähig.“
* **§ 22 Abs 4:** „Der Vorstand ist beschlussfähig, wenn der Präsident oder der Vizepräsident und mindestens zwei weitere Mitglieder
  anwesend sind. Zu einem Beschluss des Vorstands ist die einfache Mehrheit der abgegebenen Stimmen erforderlich; bei
  Stimmengleichheit entscheidet die Stimme des Vorsitzenden.“
* **§ 27 Abs 3:** „Disziplinarstrafen sind der Verweis und Geldstrafen bis zu 2.500 €; Ersatzfreiheitsstrafen sind nicht festzusetzen.
  Die Geldstrafen fließen dem Bergsportführerverband zu.“
* **§ 27 Abs 2 Satz 3:** „Der Disziplinarausschuss kann weiters einen Antrag an die Landesregierung auf Entziehung der
  Bergsportführerbewilligung stellen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 26. 12. 2026 (siehe `SbgBSFG.Umfang`): keine Entscheidung zum Salzburger Gesetz. Kein Rechtssatz in diesem Modul.

## Befunde

* **Wem die Bewilligung wegen Unverlässlichkeit, fehlender Versicherung oder versäumter Fortbildung entzogen wurde, kann nicht
  freiwilliges Mitglied werden (`freiwillig_nur_bei_genannten_gruenden`):** § 18 Abs 4 nennt nur Staatsangehörigkeit,
  Gesundheit und Verzicht (**Lesart**: abschließend).
* **Nach einer halben Stunde zählt die Anzahl nicht mehr (`vollversammlung_nach_halber_stunde`).** Ob dann noch Präsident oder
  Vizepräsident anwesend sein muss, sagt der Text nicht; das Modell gibt ohne beide `offen`.
* **Der Vorstand ist mit drei Personen beschlussfähig, wenn Präsident oder Vizepräsident darunter ist (`vorstand_drei`).**
* **Für den Antrag auf Entziehung der Bewilligung nennt § 27 Abs 2 Satz 3 keine Voraussetzung (`entziehungsantrag_grenzen`).**
  ‚Weiters‘ kann heißen: unter den Voraussetzungen des Satzes 1, oder unabhängig davon. **Lesart:** Liegen die Voraussetzungen des
  Satzes 1 vor, ist der Antrag jedenfalls zulässig; sonst bleibt es offen. Ohne Bewilligung gibt es nichts zu entziehen.

## Nicht modelliert

* Befristete Sonderregeln der Länder zu den Fristen und Sitzungen während der COVID-19-Pandemie (2020 und danach): nicht geprüft und
  nicht gerechnet; die Fristfunktionen rechnen auch für diese Tage mit den allgemeinen Fristen.

* @nicht-modelliert p18/abs2: Rechtsform, Selbstverwaltung und Sitz des Verbands.
* @nicht-modelliert p18/abs5: Ernennung von Ehrenmitgliedern durch die Vollversammlung (Ermessen).
* @nicht-modelliert p21/abs1: Zusammensetzung: alle Mitglieder; ohne Rechenregel.
* @nicht-modelliert p21/abs3: Zuständigkeitskatalog der Vollversammlung.
* @nicht-modelliert p22/abs3: Auffangzuständigkeit des Vorstands.
* @nicht-modelliert p18/abs3: Beginn und Ende der Mitgliedschaft; `ordentlich` rechnet keinen Zeitpunkt.
* @nicht-modelliert p23/abs1/satz1-3: Vertretung nach außen, Vorsitz und Bindung an die Beschlüsse; ohne Rechenregel.
* @nicht-modelliert p27/abs2/satz2: Anwendung des VStG in der Fassung bis BGBl I Nr 135/2009, also auch dessen Verjährungsregeln.
* @nicht-modelliert p29/abs3/satz1-2: Mitteilung des Wahlergebnisses und Unterrichtungsrecht der Aufsichtsbehörde.
* @nicht-modelliert p28/abs1: Inhaltsvorgabe für die Satzung.
* @nicht-modelliert p29/abs2: Teilnahme- und Antragsrechte der Aufsichtsbehörde.
* @nicht-modelliert p17/abs1: Übergabe des Abzeichens durch den Verband; der Name auf dem Abzeichen ist Tatsache.
* @nicht-modelliert p28/abs2: Versagung der Satzungsgenehmigung bei Gesetzeswidrigkeit; die Bedingung ist selbst die Prüfung.
* @nicht-modelliert p29/abs1: Aufsicht und ihr Maßstab; die Folge steht in Abs 3 Satz 3.
* § 19 und § 19a (Aufgaben und Wirkungsbereich des Verbands): Aufgabenkatalog und Zuordnung zum eigenen Wirkungsbereich.
* @nicht-modelliert p16/abs2: Veröffentlichung im Internet.
* § 17 Abs 2 nur die Inschrift; die Gestaltung des Abzeichens ist Verbandsangelegenheit.
* § 18 Abs 2 (Körperschaft öffentlichen Rechts, Sitz), Abs 5 (Ehrenmitglieder durch die Vollversammlung) nur als Mitgliedsart.
* § 21 Abs 3 und § 22 Abs 3 (Zuständigkeitskataloge), § 24 (Finanzreferent), § 25 (Ausbildungsleiter).
* § 19a Abs 3 und 4 (Weisungsfreiheit im eigenen, Weisungsbindung im übertragenen Wirkungsbereich) und § 25 (Einvernehmen mit dem
  Vorstandsmitglied für Canyoning): Zuständigkeits- und Verfahrensregeln.
* § 32 Abs 6 (Aufnahme von Canyoning-Altberechtigten als ordentliche Mitglieder, Verlust nach zwei Jahren): `ordentlich` setzt voraus,
  dass die Person nicht über § 32 Abs 6 aufgenommen wurde.
* § 28 Abs 1 und § 29 Abs 2 und 3 Satz 1 und 2 (Inhalt der Satzung, Teilnahme- und Auskunftsrechte der Aufsicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16 bis 18, 21 bis 23, 26, 27 und 29 Salzburger Bergsportführergesetz | `freiwillig_nur_bei_genannten_gruenden`, `beitrag_untergrenze`, `vollversammlung_nach_halber_stunde`, `vorstand_drei`, `disziplinar_hoechstens`, `entziehungsantrag_grenzen`

namespace AustrianLawLean.SbgBSFG.Verband

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.SbgBSFG.Befugnis (ab inkraft)

/-! ## Verzeichnis und Abzeichen (§§ 16 und 17) -/

/-- § 16 Abs 1: die Angaben, die in das Verzeichnis einzutragen sind; Telefon und E-Mail nur, wenn vorhanden. -/
structure Verzeichniseintrag where
  name : String
  firmenadresse : String
  telefon : Option String
  email : Option String
  deriving DecidableEq

/-- § 16 Abs 1: Eintrag einer Person, der eine Bewilligung erteilt ist. Wem keine erteilt ist, der hat keinen Eintrag.
@key p16/abs1 -/
def eintrag (stichtag : Datum) (bewilligungErteilt : Bool) (e : Verzeichniseintrag) : Option (Option Verzeichniseintrag) :=
  ab stichtag (if bewilligungErteilt then some e else none)

/-- Ohne Bewilligung kein Eintrag; fehlen Telefon oder E-Mail, fehlen sie im Eintrag. -/
theorem eintrag_grenze :
    eintrag ⟨2026, 1, 1⟩ true ⟨"A", "Weg 1", none, none⟩ = some (some ⟨"A", "Weg 1", none, none⟩) ∧
    eintrag ⟨2026, 1, 1⟩ false ⟨"A", "Weg 1", none, none⟩ = some none := by decide

/-- § 17 Abs 2: die Inschrift des Abzeichens; `canyoning` unterscheidet die beiden Abzeichen.
@key p17/abs2 -/
def inschrift (canyoning : Bool) : String :=
  if canyoning then "Canyoningführer - Land Salzburg" else "Berg- und Schiführer - Land Salzburg"

/-- Ausgewiesen: die beiden Inschriften. -/
theorem inschrift_beide :
    inschrift false = "Berg- und Schiführer - Land Salzburg" ∧ inschrift true = "Canyoningführer - Land Salzburg" := ⟨rfl, rfl⟩

/-! ## Mitgliedschaft (§ 18) -/

/-- Die Arten der Mitgliedschaft nach § 18. -/
inductive Mitgliedsart where
  /-- § 18 Abs 1: Inhaber einer aufrechten Bewilligung oder Berg- und Schiführeranwärter. -/
  | ordentlich
  /-- § 18 Abs 4: auf Antrag aufgenommen. -/
  | freiwillig
  /-- § 18 Abs 5: Ehrenmitglied. -/
  | ehren
  deriving DecidableEq, Repr

/-- § 18 Abs 1: Ordentliches Mitglied ist, wer eine aufrechte Bewilligung hat oder Berg- und Schiführeranwärter ist. Beginn und
Ende der Mitgliedschaft (Abs 3) rechnet die Funktion nicht.
@key p18/abs1 -/
def ordentlich (stichtag : Datum) (aufrechteBewilligung anwaerter : Bool) : Option Bool :=
  ab stichtag (aufrechteBewilligung || anwaerter)

/-- Beide Wege zur ordentlichen Mitgliedschaft. -/
theorem ordentlich_grenze :
    ordentlich ⟨2026, 1, 1⟩ true false = some true ∧ ordentlich ⟨2026, 1, 1⟩ false true = some true ∧
    ordentlich ⟨2026, 1, 1⟩ false false = some false := by decide

/-- Warum die Bewilligung nicht mehr besteht. -/
inductive Endgrund where
  | staatsangehoerigkeitVerloren
  | gesundheitVerloren
  | verzicht
  | unverlaesslich
  | versicherungWeg
  | fortbildungVersaeumt
  deriving DecidableEq, Repr

/-- § 18 Abs 4: Kann die Person auf Antrag als freiwilliges Mitglied aufgenommen werden? Die Aufnahme selbst ist ein „können“ der
Vollversammlung (§ 21 Abs 3 Z 4). Für andere Endgründe nennt das Gesetz die Aufnahme nicht; das Modell sagt `false`, weil Abs 4 die
Gründe aufzählt (**Lesart**: abschließend).
@key p18/abs4 -/
def freiwilligAufnehmbar (stichtag : Datum) (antrag : Bool) (g : Endgrund) : Option Bool :=
  ab stichtag <|
    antrag &&
      match g with
      | .staatsangehoerigkeitVerloren | .gesundheitVerloren | .verzicht => true
      | .unverlaesslich | .versicherungWeg | .fortbildungVersaeumt => false

/-- Genau die drei genannten Gründe, und nur auf Antrag. -/
theorem freiwillig_nur_bei_genannten_gruenden (g : Endgrund) :
    freiwilligAufnehmbar ⟨2026, 1, 1⟩ true g = some true ↔
      g = .staatsangehoerigkeitVerloren ∨ g = .gesundheitVerloren ∨ g = .verzicht := by
  cases g <;> decide

/-- Ohne Antrag nie. -/
theorem freiwillig_ohne_antrag (stichtag : Datum) (h : Datum.le inkraft stichtag = true) (g : Endgrund) :
    freiwilligAufnehmbar stichtag false g = some false := by
  unfold freiwilligAufnehmbar ab
  simp [h]

example : freiwilligAufnehmbar ⟨2026, 1, 1⟩ false .verzicht = some false := freiwillig_ohne_antrag _ (by decide) _

/-- § 18 Abs 6 Satz 1: Ordentliche und freiwillige Mitglieder leisten den Mitgliedsbeitrag; Ehrenmitglieder nennt der Satz nicht (wer zugleich ordentlich ist, zahlt als ordentliches Mitglied; die Eingabe nennt dann
`.ordentlich`).
@key p18/abs6 -/
def beitragPflichtig (stichtag : Datum) (art : Mitgliedsart) : Option Bool :=
  ab stichtag (match art with | .ordentlich | .freiwillig => true | .ehren => false)

/-- § 18 Abs 6 Satz 3: Die Höhe darf 25 % des empfohlenen Tagsatzes nicht unterschreiten; Beträge in Cent. Verglichen wird ohne
Rundung: Beitrag mal vier ist mindestens der Tagsatz. Nur die Mindesthöhe; dass alle Beitragspflichtigen den Beitrag „in gleicher
Höhe“ zu entrichten haben, prüft die Funktion nicht.
@key p18/abs6/satz3 -/
def beitragMindesthoeheErfuellt (stichtag : Datum) (beitragCent tagsatzCent : Nat) : Option Bool :=
  ab stichtag (decide (tagsatzCent ≤ 4 * beitragCent))

/-- Bei einem Tagsatz von 400,02 Euro sind 100,01 Euro zu wenig (25 % sind 100,005 Euro), 100,02 Euro genug. -/
theorem beitrag_untergrenze :
    beitragMindesthoeheErfuellt ⟨2026, 1, 1⟩ 10000 40000 = some true ∧ beitragMindesthoeheErfuellt ⟨2026, 1, 1⟩ 9999 40000 = some false ∧
    beitragMindesthoeheErfuellt ⟨2026, 1, 1⟩ 10000 40002 = some false ∧ beitragMindesthoeheErfuellt ⟨2026, 1, 1⟩ 10001 40002 = some true := by
  decide

/-- § 18 Abs 7: Stimmrecht in der Vollversammlung sowie Wahlrecht und Wählbarkeit: Freiwillige und Ehrenmitglieder haben keines.
Ob das auch einen Inhaber einer Bewilligung trifft, der zugleich Ehrenmitglied ist, sagt der Text nicht (`offen`).
@key p18/abs7 -/
def stimmrecht (stichtag : Datum) (istOrdentlich istEhrenmitglied : Bool) : Option Wertung :=
  ab stichtag (if !istOrdentlich then .nein else if istEhrenmitglied then .offen else .ja)

/-- Die vier Fälle. -/
theorem stimmrecht_nur_ordentlich :
    stimmrecht ⟨2026, 1, 1⟩ true false = some .ja ∧ stimmrecht ⟨2026, 1, 1⟩ false false = some .nein ∧
    stimmrecht ⟨2026, 1, 1⟩ false true = some .nein ∧ stimmrecht ⟨2026, 1, 1⟩ true true = some .offen := by decide

/-! ## Vollversammlung (§ 21) -/

/-- § 21 Abs 2: mindestens einmal jährlich einzuberufen.
@key p21/abs2 -/
def jahresversammlungErfuellt (stichtag : Datum) (einberufungenImJahr : Nat) : Option Bool :=
  ab stichtag (decide (1 ≤ einberufungenImJahr))

/-- Die Versammlung: `minutenNachBeginn` seit dem in der Einladung festgesetzten Beginn. -/
structure Versammlung where
  alleOrdnungsgemaessEingeladen : Bool
  mitglieder : Nat
  anwesend : Nat
  praesidentOderVizeAnwesend : Bool
  minutenNachBeginn : Nat
  deriving DecidableEq

/-- § 21 Abs 4 Sätze 1 und 2: Beschlussfähigkeit. Die Einladung aller Mitglieder ist Voraussetzung des Abs 4; die Hälfte ist mindestens
die halbe Mitgliederzahl. Ab 30 Minuten nach Beginn entfällt das Erfordernis der Anzahl; ob dann noch Präsident oder Vizepräsident
nötig ist, ist offen. Unmögliche Zahlen (keine Mitglieder, mehr Anwesende als Mitglieder, der Präsident anwesend bei null
Anwesenden) geben `none`.
@key p21/abs4/satz1
@key p21/abs4/satz2 -/
def vollversammlungBeschlussfaehig (stichtag : Datum) (v : Versammlung) : Option Wertung :=
  if v.mitglieder == 0 || v.mitglieder < v.anwesend || (v.praesidentOderVizeAnwesend && v.anwesend == 0) then none else
  ab stichtag <|
    if !v.alleOrdnungsgemaessEingeladen then .nein
    else if decide (v.mitglieder ≤ 2 * v.anwesend) && v.praesidentOderVizeAnwesend then .ja
    else if decide (30 ≤ v.minutenNachBeginn) then (if v.praesidentOderVizeAnwesend then .ja else .offen)
    else .nein

/-- Eine Versammlung mit zehn Mitgliedern, fünf anwesend, zur Beginnzeit. -/
def beispielVersammlung : Versammlung :=
  { alleOrdnungsgemaessEingeladen := true, mitglieder := 10, anwesend := 5, praesidentOderVizeAnwesend := true, minutenNachBeginn := 0 }

/-- Die Hälfte, die halbe Stunde und die Einladung, jeweils an der Grenze. -/
theorem vollversammlung_nach_halber_stunde :
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ beispielVersammlung = some .ja ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ { beispielVersammlung with anwesend := 4 } = some .nein ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ { beispielVersammlung with anwesend := 1, minutenNachBeginn := 29 } = some .nein ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ { beispielVersammlung with anwesend := 1, minutenNachBeginn := 30 } = some .ja ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩
      { beispielVersammlung with anwesend := 1, minutenNachBeginn := 30, praesidentOderVizeAnwesend := false } = some .offen ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩
      { beispielVersammlung with alleOrdnungsgemaessEingeladen := false, anwesend := 10, minutenNachBeginn := 60 } = some .nein := by
  decide

/-- Unmögliche Zahlen geben keine Antwort. -/
example : vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ { beispielVersammlung with anwesend := 11 } = none ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ { beispielVersammlung with anwesend := 0 } = none ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩
      { beispielVersammlung with mitglieder := 0, anwesend := 0, praesidentOderVizeAnwesend := false } = none := by decide

/-- § 21 Abs 4 Satz 3: Beschlüsse und Wahlen mit einfacher Mehrheit der abgegebenen Stimmen (**Lesart**: mehr Ja- als Nein-Stimmen,
Stimmengleichheit ist kein Beschluss).
@key p21/abs4/satz3 -/
def angenommenVollversammlung (stichtag : Datum) (ja nein : Nat) : Option Bool :=
  ab stichtag (decide (nein < ja))

/-- Gleichstand genügt nicht. -/
theorem vollversammlung_mehrheit :
    angenommenVollversammlung ⟨2026, 1, 1⟩ 3 2 = some true ∧ angenommenVollversammlung ⟨2026, 1, 1⟩ 2 2 = some false := by decide

/-! ## Vorstand, Präsident und Rechnungsprüfer (§§ 22, 23, 26) -/

/-- § 22 Abs 1: Zusammensetzung des Vorstands: fünf Mitglieder, mindestens eines mit Berg- und Schiführerbewilligung und mindestens
eines mit Canyoningführerbewilligung, auf fünf Jahre gewählt.
@key p22/abs1 -/
def vorstandRichtig (stichtag : Datum) (mitglieder bergSchifuehrer canyoningfuehrer funktionsdauerJahre : Nat) : Option Bool :=
  if mitglieder < bergSchifuehrer ∨ mitglieder < canyoningfuehrer then none else
  ab stichtag (decide (mitglieder = 5) && decide (1 ≤ bergSchifuehrer) && decide (1 ≤ canyoningfuehrer) && decide (funktionsdauerJahre = 5))

/-- Beide Berufsgruppen müssen vertreten sein. -/
theorem vorstand_zusammensetzung :
    vorstandRichtig ⟨2026, 1, 1⟩ 5 1 1 5 = some true ∧ vorstandRichtig ⟨2026, 1, 1⟩ 5 5 0 5 = some false ∧
    vorstandRichtig ⟨2026, 1, 1⟩ 5 0 5 5 = some false ∧ vorstandRichtig ⟨2026, 1, 1⟩ 4 1 1 5 = some false ∧
    vorstandRichtig ⟨2026, 1, 1⟩ 5 1 1 4 = some false := by decide

/-- § 22 Abs 2: Rechtzeitigkeit der Einberufung binnen zwei Wochen nach dem schriftlichen Verlangen eines Vorstandsmitglieds. Ob das
Fristende an einem freien Tag rückt, ist nicht entschieden (dann `offen`). `none`, wenn das Verlangen nicht schriftlich ist (es löst
die Frist nicht aus) oder die Sitzung vor dem Verlangen einberufen wurde.
@key p22/abs2 -/
def einberufungRechtzeitig (verlangen : Datum) (schriftlich : Bool) (einberufen : Datum) : Option Wertung :=
  if !schriftlich || !Datum.le verlangen einberufen then none else
  ab verlangen (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage verlangen 14) einberufen)

/-- Zwei Wochen ab Donnerstag, 1. Jänner 2026: Donnerstag, der 15. Jänner, ja; der 16. nein. Fällt das Ende auf einen Samstag
(17. Jänner), bleibt der Montag danach offen. -/
theorem vorstand_einberufung_grenze :
    einberufungRechtzeitig ⟨2026, 1, 1⟩ true ⟨2026, 1, 15⟩ = some .ja ∧
    einberufungRechtzeitig ⟨2026, 1, 1⟩ true ⟨2026, 1, 16⟩ = some .nein ∧
    einberufungRechtzeitig ⟨2026, 1, 3⟩ true ⟨2026, 1, 19⟩ = some .offen := by decide +kernel

/-- Ohne Schriftlichkeit und bei einer Einberufung vor dem Verlangen keine Antwort; am Tag des Verlangens rechtzeitig. -/
example : einberufungRechtzeitig ⟨2026, 1, 8⟩ false ⟨2026, 1, 9⟩ = none ∧
    einberufungRechtzeitig ⟨2026, 1, 8⟩ true ⟨2026, 1, 7⟩ = none ∧
    einberufungRechtzeitig ⟨2026, 1, 8⟩ true ⟨2026, 1, 8⟩ = some .ja := by decide +kernel

/-- § 22 Abs 4 Satz 1: Beschlussfähigkeit des Vorstands: Präsident oder Vizepräsident und mindestens zwei weitere Mitglieder.
`weitere` zählt die anwesenden Mitglieder außer dem einen Vorsitzenden, der die Voraussetzung erfüllt.
@key p22/abs4/satz1 -/
def vorstandBeschlussfaehig (stichtag : Datum) (praesidentOderVize : Bool) (weitere : Nat) : Option Bool :=
  if 5 < weitere + (if praesidentOderVize then 1 else 0) then none else
  ab stichtag (praesidentOderVize && decide (2 ≤ weitere))

/-- Drei Anwesende mit Präsident oder Vize, nicht ohne. -/
theorem vorstand_drei :
    vorstandBeschlussfaehig ⟨2026, 1, 1⟩ true 2 = some true ∧ vorstandBeschlussfaehig ⟨2026, 1, 1⟩ true 1 = some false ∧
    vorstandBeschlussfaehig ⟨2026, 1, 1⟩ false 4 = some false := by decide

/-- § 22 Abs 4 Satz 2: einfache Mehrheit der abgegebenen Stimmen; bei Stimmengleichheit entscheidet die Stimme des Vorsitzenden. `none`, wenn mehr als fünf Stimmen abgegeben wären oder der
Vorsitzende mit Ja gestimmt haben soll, aber niemand mit Ja gestimmt hat.
@key p22/abs4/satz2 -/
def angenommenVorstand (stichtag : Datum) (ja nein : Nat) (vorsitzendeStimmeJa : Bool) : Option Bool :=
  if 5 < ja + nein || (vorsitzendeStimmeJa && ja == 0) then none else
  ab stichtag (decide (nein < ja) || (decide (ja = nein) && vorsitzendeStimmeJa))

/-- Der Vorsitzende entscheidet nur bei Gleichstand. -/
theorem vorstand_stichentscheid :
    angenommenVorstand ⟨2026, 1, 1⟩ 2 2 true = some true ∧ angenommenVorstand ⟨2026, 1, 1⟩ 2 2 false = some false ∧
    angenommenVorstand ⟨2026, 1, 1⟩ 3 2 false = some true ∧ angenommenVorstand ⟨2026, 1, 1⟩ 2 3 true = some false := by decide

/-- Ohne eine Ja-Stimme kann der Vorsitzende nicht mit Ja gestimmt haben; ohne jede Stimme ist nichts beschlossen. -/
example : angenommenVorstand ⟨2026, 1, 1⟩ 0 0 true = none ∧ angenommenVorstand ⟨2026, 1, 1⟩ 0 0 false = some false ∧
    angenommenVorstand ⟨2026, 1, 1⟩ 4 2 false = none ∧ angenommenVorstand ⟨2026, 1, 1⟩ 3 0 true = some true := by decide

/-- § 23 Abs 1 Satz 4: Verbindlichkeiten begründende Rechtsgeschäfte bedürfen der Schriftform und der Unterschrift von Präsident
und Finanzreferent. Für den Präsidenten unterschreibt bei Vertretung der Vizepräsident (§ 23 Abs 2).
@key p23/abs1/satz4 -/
def verbindlichkeitFormgerecht (stichtag : Datum) (schriftlich praesidentOderVertreterUnterschrieben finanzreferentUnterschrieben : Bool) : Option Bool :=
  ab stichtag (schriftlich && praesidentOderVertreterUnterschrieben && finanzreferentUnterschrieben)

/-- Jede der drei Voraussetzungen ist nötig. -/
theorem form_alle_drei :
    verbindlichkeitFormgerecht ⟨2026, 1, 1⟩ true true true = some true ∧
    verbindlichkeitFormgerecht ⟨2026, 1, 1⟩ false true true = some false ∧
    verbindlichkeitFormgerecht ⟨2026, 1, 1⟩ true false true = some false ∧
    verbindlichkeitFormgerecht ⟨2026, 1, 1⟩ true true false = some false := by decide

/-- § 23 Abs 2: Der Vizepräsident vertritt den Präsidenten bei Verhinderung und wenn die Funktion dauernd erledigt ist.
@key p23/abs2 -/
def vizeVertritt (stichtag : Datum) (praesidentVerhindert funktionErledigt : Bool) : Option Bool :=
  ab stichtag (praesidentVerhindert || funktionErledigt)

/-- Beide Fälle der Vertretung. -/
theorem vize_vertritt_grenze :
    vizeVertritt ⟨2026, 1, 1⟩ true false = some true ∧ vizeVertritt ⟨2026, 1, 1⟩ false true = some true ∧
    vizeVertritt ⟨2026, 1, 1⟩ false false = some false := by decide

/-- § 26 Abs 1: zwei fachkundige Rechnungsprüfer auf fünf Jahre, nicht Mitglieder des Vorstands; die Mitgliedschaft im Verband ist
nicht verlangt.
@key p26/abs1 -/
def rechnungsprueferRichtig (stichtag : Datum) (anzahl funktionsdauerJahre : Nat) (fachkundig imVorstand : Bool) : Option Bool :=
  ab stichtag (decide (anzahl = 2) && decide (funktionsdauerJahre = 5) && fachkundig && !imVorstand)

/-- Grenzen der Zusammensetzung. -/
theorem rechnungspruefer_grenze :
    rechnungsprueferRichtig ⟨2026, 1, 1⟩ 2 5 true false = some true ∧
    rechnungsprueferRichtig ⟨2026, 1, 1⟩ 3 5 true false = some false ∧
    rechnungsprueferRichtig ⟨2026, 1, 1⟩ 2 4 true false = some false ∧
    rechnungsprueferRichtig ⟨2026, 1, 1⟩ 2 5 false false = some false ∧
    rechnungsprueferRichtig ⟨2026, 1, 1⟩ 2 5 true true = some false := by decide

/-- § 26 Abs 2: Prüfung mindestens einmal jährlich.
@key p26/abs2 -/
def pruefungJaehrlichErfuellt (stichtag : Datum) (pruefungenImJahr : Nat) : Option Bool :=
  ab stichtag (decide (1 ≤ pruefungenImJahr))

/-- Null Prüfungen genügen nicht. -/
theorem jahrespruefung_grenze :
    pruefungJaehrlichErfuellt ⟨2026, 1, 1⟩ 0 = some false ∧ pruefungJaehrlichErfuellt ⟨2026, 1, 1⟩ 1 = some true := by decide

/-! ## Disziplinarrecht (§ 27) -/

/-- § 27 Abs 1: drei Mitglieder des Verbands, auf fünf Jahre, nicht Mitglieder des Vorstands.
@key p27/abs1 -/
def disziplinarausschussRichtig (stichtag : Datum) (anzahl funktionsdauerJahre : Nat) (alleVerbandsmitglieder einerImVorstand : Bool) :
    Option Bool :=
  ab stichtag (decide (anzahl = 3) && decide (funktionsdauerJahre = 5) && alleVerbandsmitglieder && !einerImVorstand)

/-- Grenzen der Zusammensetzung. -/
theorem ausschuss_grenze :
    disziplinarausschussRichtig ⟨2026, 1, 1⟩ 3 5 true false = some true ∧
    disziplinarausschussRichtig ⟨2026, 1, 1⟩ 2 5 true false = some false ∧
    disziplinarausschussRichtig ⟨2026, 1, 1⟩ 3 4 true false = some false ∧
    disziplinarausschussRichtig ⟨2026, 1, 1⟩ 3 5 false false = some false ∧
    disziplinarausschussRichtig ⟨2026, 1, 1⟩ 3 5 true true = some false := by decide

/-- § 27 Abs 2 Satz 1: Eine Disziplinarstrafe setzt ein Mitglied voraus, das durch sein Verhalten das Standesansehen schädigt oder
Pflichten gegenüber dem Verband verletzt. „Kann“ verhängen: Ermessen; `ja` heißt nur, dass die Voraussetzungen vorliegen.
@key p27/abs2/satz1 -/
def disziplinarstrafeMoeglich (stichtag : Datum) (mitglied schaedigtAnsehen verletztPflicht : Bool) : Option Bool :=
  ab stichtag (mitglied && (schaedigtAnsehen || verletztPflicht))

/-- Nichtmitglieder trifft § 27 nicht; eine der beiden Verletzungen genügt. -/
theorem disziplinar_voraussetzungen :
    disziplinarstrafeMoeglich ⟨2026, 1, 1⟩ true true false = some true ∧
    disziplinarstrafeMoeglich ⟨2026, 1, 1⟩ true false true = some true ∧
    disziplinarstrafeMoeglich ⟨2026, 1, 1⟩ true false false = some false ∧
    disziplinarstrafeMoeglich ⟨2026, 1, 1⟩ false true true = some false := by decide

/-- § 27 Abs 2 Satz 3: Darf der Disziplinarausschuss bei der Landesregierung die Entziehung der Bewilligung beantragen?
`bewilligung` ist die aufrechte Bergsportführerbewilligung der betroffenen Person. Mit ihr und den Voraussetzungen des Satzes 1 `ja`,
ohne diese `offen` (**Lesart**: Ob ‚weiters‘ sie verlangt, sagt der Text nicht), ohne Bewilligung `nein`. Über die Entziehung selbst
entscheidet die Landesregierung.
@key p27/abs2/satz3 -/
def entziehungsantragStellbar (stichtag : Datum) (bewilligung schaedigtAnsehen verletztPflicht : Bool) : Option Wertung :=
  ab stichtag (if !bewilligung then .nein else if schaedigtAnsehen || verletztPflicht then .ja else .offen)

/-- Die Fälle: eine Verletzung genügt für `ja`, ohne Verletzung offen, ohne Bewilligung nein. -/
theorem entziehungsantrag_grenzen :
    entziehungsantragStellbar ⟨2026, 1, 1⟩ true true false = some .ja ∧
    entziehungsantragStellbar ⟨2026, 1, 1⟩ true false true = some .ja ∧
    entziehungsantragStellbar ⟨2026, 1, 1⟩ true false false = some .offen ∧
    entziehungsantragStellbar ⟨2026, 1, 1⟩ false true true = some .nein ∧
    entziehungsantragStellbar ⟨2011, 3, 31⟩ true true true = none := by decide

/-- Die Disziplinarstrafe nach § 27 Abs 3. -/
inductive Strafe where
  | verweis
  | geld (cent : Nat)
  | ersatzfreiheit
  deriving DecidableEq, Repr

/-- § 27 Abs 3 Satz 1: Zulässig sind der Verweis und Geldstrafen bis 2 500 Euro; Ersatzfreiheitsstrafen sind nicht festzusetzen.
@key p27/abs3 -/
def strafeZulaessig (stichtag : Datum) : Strafe → Option Bool
  | .verweis => ab stichtag true
  | .geld c => ab stichtag (decide (c ≤ 250000))
  | .ersatzfreiheit => ab stichtag false

/-- Keine zulässige Disziplinargeldstrafe übersteigt 2 500 Euro. -/
theorem disziplinar_hoechstens (stichtag : Datum) (c : Nat) (h : strafeZulaessig stichtag (.geld c) = some true) : c ≤ 250000 := by
  have e : strafeZulaessig stichtag (.geld c) = ab stichtag (decide (c ≤ 250000)) := rfl
  rw [e] at h
  unfold ab at h
  split at h
  · injection h with h
    exact of_decide_eq_true h
  · cases h

example : (250000 : Nat) ≤ 250000 := disziplinar_hoechstens ⟨2026, 1, 1⟩ 250000 (by decide)

/-- Beide Seiten des Höchstbetrags; keine Ersatzfreiheitsstrafe. -/
theorem disziplinar_grenzen :
    strafeZulaessig ⟨2026, 1, 1⟩ (.geld 250000) = some true ∧ strafeZulaessig ⟨2026, 1, 1⟩ (.geld 250001) = some false ∧
    strafeZulaessig ⟨2026, 1, 1⟩ .verweis = some true ∧ strafeZulaessig ⟨2026, 1, 1⟩ .ersatzfreiheit = some false ∧
    strafeZulaessig ⟨2011, 3, 31⟩ .verweis = none := by decide

/-! ## Aufsicht (§§ 28 und 29) -/

/-- § 29 Abs 3 Satz 3: Die Aufsichtsbehörde hat Beschlüsse, Verfügungen und Wahlen aufzuheben, die gegen Gesetze, Verordnungen oder
die Satzung verstoßen.
@key p29/abs3/satz3 -/
def aufzuheben (stichtag : Datum) (gegenGesetz gegenVerordnung gegenSatzung : Bool) : Option Bool :=
  ab stichtag (gegenGesetz || gegenVerordnung || gegenSatzung)

/-- Jeder der drei Verstöße genügt. -/
theorem aufheben_grenze :
    aufzuheben ⟨2026, 1, 1⟩ true false false = some true ∧ aufzuheben ⟨2026, 1, 1⟩ false true false = some true ∧
    aufzuheben ⟨2026, 1, 1⟩ false false true = some true ∧ aufzuheben ⟨2026, 1, 1⟩ false false false = some false := by decide

end AustrianLawLean.SbgBSFG.Verband
