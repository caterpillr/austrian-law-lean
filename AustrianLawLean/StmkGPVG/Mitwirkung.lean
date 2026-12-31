import AustrianLawLean.StmkGPVG.Wahl

/-!
# Steiermärkisches Gemeinde-Personalvertretungsgesetz 1994: Mitwirkung und gemeinderätliche Personalkommission

@nicht-modelliert p10/abs4/satz2: gleiche Verhandlungen nach einem abgelehnten Antrag; ohne eigene Frist gerechnet
@nicht-modelliert p47/abs2/s1/satz1-3: Wahl, Namhaftmachung und Wählbarkeit der Vertreter
@nicht-modelliert p10/abs1: Überblick über die Mitwirkungsrechte
@nicht-modelliert p10/abs4/satz3-4: Beiziehung von Berufsvereinigung und Sachkundigen, Verschwiegenheit
@nicht-modelliert p10/abs9: unverzügliche Mitteilungen; ‚unverzüglich‘ ist ein unbestimmter Begriff
@nicht-modelliert p10/abs10: Mitteilung genereller Überstundenanordnungen
@nicht-modelliert p10/abs11: Aufgaben des Dienststellenausschusses
@nicht-modelliert p10/abs12: Einsicht in Aufzeichnungen
@nicht-modelliert p47/abs3-7: Ersatzmitglieder, Konstituierung, Ausscheiden, Ruhen, Vorsitz
@nicht-modelliert p48/abs2-6: Nichtöffentlichkeit, Teilnahme, Bericht, Leitung, Protokoll
@nicht-modelliert p50/abs2/satz2: Stimme des Vorsitzenden bei Stimmengleichheit
@nicht-modelliert p50/abs3: Ferienausschuss

Keine Rechtsauskunft. Siehe README.

Fassung: § 10 (`LST40034796`, seit 1. 9. 2025), § 47 (`LST40007218`, seit 18. 6. 1994), § 48 (`LST40007219`, seit 18. 6. 1994), § 50
(`LST40007221`, seit 18. 6. 1994), RIS, Gesetzesnummer `20000442`, abgefragt am 31. Dezember 2026. CC BY 4.0.

## Geltungsbeginn

Das Modul rechnet Kalendertage erst ab dem 1. Jänner 2000; frühere Ereignisse beantwortet es mit `offen`. § 10 gilt in der Fassung seit 1. September 2025; nach § 54 Abs 6 hat das LGBl. Nr. 68/2025 nur § 10 Abs 12 erster Satz geändert. Die hier
gerechneten Absätze 2 bis 8 sind davon nicht berührt. Die §§ 47, 48 und 50 haben im Index keine frühere Fassung.

**Frühjahr 2020:** Die Fristen der §§ 10, 48 und 50 sind Fristen zwischen Dienstgeber und Personalvertretung, kein Verfahren vor einer
Behörde oder einem Gericht; eine Fristenunterbrechung 2020 (COVID-19-VwBG) wendet das Modell nicht an (Lesart).

## Zitate

* **§ 10 Abs 3:** „In den Fällen des Abs.2 Z.4 und 11 können unaufschiebbare Maßnahmen vom Dienstgeber durchgeführt werden, ohne daß das vorgesehene Einvernehmen anzustreben ist.“
* **§ 10 Abs 4:** „Der Dienstgeber hat spätestens zwei Wochen vor der Entscheidung oder Antragstellung an das zur Entscheidung zuständige Organ der Gemeinde über die beabsichtigten Maßnahmen gemäß Abs.2 mit dem Dienststellenausschuß (dem Dienststellenpersonalvertreter) Verhandlungen zu führen.“
* **§ 10 Abs 6:** „Folgende Angelegenheiten hat der Dienstgeber spätestens zwei Wochen vor der Entscheidung oder Antragstellung dem Dienststellenausschuß (dem Dienststellenpersonalvertreter), wenn ein Zentralausschuß nicht besteht, zur Kenntnis zu bringen:“
  „Erhebt der Dienststellenausschuß (der Dienststellenpersonalvertreter) innerhalb von zwei Wochen gegen die beabsichtigte Maßnahme einen begründeten Einspruch, so ist der Einspruch dem zur Entscheidung zuständigen Organ der Gemeinde vorzulegen.“
* **§ 10 Abs 7:** „spätestens vier Wochen vor der Festlegung durch den Dienstgeber dem Dienststellenausschuß (dem Dienststellenpersonalvertreter) zur Kenntnis zu bringen.“
* **§ 10 Abs 8:** „Bei Maßnahmen, die sofort getroffen werden müssen, insbesondere bei drohender Gefahr und in Katastrophenfällen, sind die Abs.2 bis 6 nicht anzuwenden.“
* **§ 48 Abs 1:** „spätestens eine Woche vor der Sitzung einzuberufen. Die Sitzung ist innerhalb von zwei Wochen einzuberufen, wenn es unter Angabe des Grundes wenigstens von einem Drittel der Dienstgeber- oder Dienstnehmervertreter verlangt wird.“
* **§ 50 Abs 1:** „wenn mindestens je die Hälfte der Dienstgebervertreter und der Dienstnehmervertreter anwesend ist.“
* **§ 50 Abs 4:** „Kommt ein gültiger Beschluß innerhalb von drei Monaten nicht zustande, so entscheidet das zuständige Organ des Dienstgebers endgültig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Beginn der zwei Wochen des Einspruchs (§ 10 Abs 6):** Der Text nennt keinen Beginn; das Modell rechnet ab dem Tag, an dem die Angelegenheit
  dem Ausschuss zur Kenntnis gebracht wird.
* **Beginn der drei Monate (§ 50 Abs 4):** Auch hier nennt der Text keinen Beginn. Er ist eine Eingabe (`befassung`, etwa der Tag, an dem die
  Kommission befasst wurde).
* **Fristende am freien Tag:** Vorwärtsfristen antworten zwischen dem rechnerischen Tag und dem nach § 33 Abs 2 AVG verschobenen Tag `offen`;
  Rückwärtsfristen wie `Wahl.spaetestensVor`.

## Rechtsprechung

Die Suche beim VwGH nach ‚GdPVG Stmk 1994‘ (31. Dezember 2026) ergab fünf Rechtssätze; keiner betrifft die §§ 10, 47, 48 oder 50.

## Nicht modelliert

* § 10 Abs 2 und 6: welche Maßnahme unter welche Ziffer fällt; die Ziffer ist Eingabe.
* § 11 (wirtschaftliche Angelegenheiten) und § 14 (Zentralausschuss) außer der Zuständigkeit in `zustaendig`.
-/

-- Modultabelle: §§ 10, 47, 48, 50 Gemeinde-Personalvertretungsgesetz 1994, Steiermark (Mitwirkung, Einspruch, Personalkommission) | `stmkgpvg_einspruch_frist`, `stmkgpvg_kommission_groesse`

namespace AustrianLawLean.StmkGPVG.Mitwirkung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.StmkGPVG.Wahl

/-- Ab diesem Tag rechnet das Modul Kalendertage (`Datum.toTag`; das Gesetz steht seit 1994 im Index). -/
def inkraft : Datum := ⟨2000, 1, 1⟩

/-- Welche Art Angelegenheit nach § 10: Einvernehmen (Abs 2), Kenntnis (Abs 6), grundsätzliche Urlaubseinteilung (Abs 7) oder
    unverzügliche Mitteilung (Abs 9). -/
inductive Angelegenheit where
  /-- § 10 Abs 2. -/
  | einvernehmen
  /-- § 10 Abs 6. -/
  | kenntnis
  /-- § 10 Abs 7. -/
  | urlaubseinteilung
  /-- § 10 Abs 9. -/
  | mitteilung
  deriving DecidableEq, Repr

/-- Wer zu befassen ist. -/
inductive Organ where
  /-- Dienststellenausschuss oder Dienststellenpersonalvertreter. -/
  | dienststellenausschuss
  /-- Zentralausschuss (§ 14 Abs 1 Z 4). -/
  | zentralausschuss
  deriving DecidableEq, Repr

/-- § 10 Abs 2, 6, 7, 9 mit § 14 Abs 1 Z 4: Besteht ein Zentralausschuss, nimmt er die Angelegenheiten der Abs 2, 6 und 9 wahr; die
    Urlaubseinteilung des Abs 7 ist „auch bei Bestehen eines Zentralausschusses“ dem Dienststellenausschuss mitzuteilen.
    @key p10/abs2 @key p10/abs7 -/
def zustaendig (a : Angelegenheit) (zentralausschussBesteht : Bool) : Organ :=
  match a with
  | .urlaubseinteilung => .dienststellenausschuss
  | _ => if zentralausschussBesteht then .zentralausschuss else .dienststellenausschuss

/-- Sind die Verfahren des § 10 Abs 2 bis 6 anzuwenden? Nein bei Maßnahmen, die sofort getroffen werden müssen (Abs 8). Bei den Ziffern 4 und
    11 des Abs 2 darf der Dienstgeber unaufschiebbare Maßnahmen ohne Einvernehmen durchführen (Abs 3); bei anderen Ziffern gibt Abs 3 das nicht.
    `ziffer` ist die Ziffer des Abs 2. Das Ergebnis sagt, ob das Einvernehmen vor der Maßnahme anzustreben ist; die Verständigung
    (Abs 3 Satz 2, Abs 8 Satz 2) bleibt. @key p10/abs3 @key p10/abs8 -/
def einvernehmenVorher (ziffer : Nat) (sofort unaufschiebbar : Wertung) : Option Wertung :=
  if ziffer = 0 ∨ 13 < ziffer then none
  else
    let abs3 := if ziffer = 4 ∨ ziffer = 11 then unaufschiebbar else .nein
    some (Wertung.nicht (Wertung.oder sofort abs3))

/-- § 10 Abs 4 und 6: verhandeln bzw. zur Kenntnis bringen „spätestens zwei Wochen vor der Entscheidung oder Antragstellung“.
    Bei Maßnahmen, die sofort getroffen werden müssen (Abs 8), gelten die Absätze 2 bis 6 nicht: `ja` heißt hier, dass keine Frist
    verletzt ist. Die Ausnahme vom Einvernehmen für unaufschiebbare Maßnahmen (Abs 3) ist hier nicht erfasst: Die Frage ist nur,
    ob zwei Wochen vorher befasst wurde. @key p10/abs4/satz1 @key p10/abs6 -/
def befassungRechtzeitig (entscheidung befassung : Datum) (sofort : Wertung) : Wertung :=
  if Datum.lt entscheidung inkraft then .offen else Wertung.oder sofort (spaetestensVor entscheidung befassung 14)

/-- § 10 Abs 7: die grundsätzliche Urlaubseinteilung, „von denen eine größere Gruppe von Bediensteten zugleich betroffen ist“, spätestens
    vier Wochen vor der Festlegung; ohne größere Gruppe entsteht die Pflicht nicht (`ja`: keine Frist verletzt). @key p10/abs7 -/
def urlaubsplanRechtzeitig (festlegung mitteilung : Datum) (groessereGruppe : Wertung) : Wertung :=
  if Datum.lt festlegung inkraft then .offen
  else Wertung.oder (Wertung.nicht groessereGruppe) (spaetestensVor festlegung mitteilung 28)

/-- § 10 Abs 6 Schlussteil: der begründete Einspruch innerhalb von zwei Wochen ab der Mitteilung (Lesart). Ein rechtzeitiger, begründeter
    Einspruch ist dem zuständigen Organ vorzulegen. @key p10/abs6 -/
def einspruchVorzulegen (mitteilung einspruch : Datum) (begruendet sofort : Wertung) : Wertung :=
  if Datum.lt mitteilung inkraft ∨ Datum.lt einspruch mitteilung = true then .offen
  else Wertung.und (Wertung.nicht sofort)
    (Wertung.und begruendet (rechtzeitigMitOderOhneVerschiebung (mitteilung.plusTage 14) einspruch))

/-- § 10 Abs 5: Kommt im Verfahren des Abs 4 kein Einvernehmen zustande, ist vor der Entscheidung in der gemeinderätlichen
    Personalkommission zu beraten. `none`, wenn es keinen Dienststellenausschuss und damit keine Kommission gibt (§ 47 Abs 1). Bei
    Maßnahmen, die sofort getroffen werden müssen, gilt Abs 5 nicht (Abs 8). Unaufschiebbare Maßnahmen nach Abs 3 sind nicht erfasst.
    @key p10/abs5 -/
def kommissionZuBefassen (ausschussBesteht : Bool) (einvernehmenErzielt sofort : Wertung) : Option Wertung :=
  if ausschussBesteht then some (Wertung.und (Wertung.nicht sofort) (Wertung.nicht einvernehmenErzielt)) else none

/-- Zusammensetzung nach § 47 Abs 2. -/
structure Sitze where
  /-- Dienstgebervertreter. -/
  dienstgeber : Nat
  /-- Dienstnehmervertreter. -/
  dienstnehmer : Nat
  deriving DecidableEq, Repr

/-- § 47 Abs 1 und 2: Die Kommission besteht in Gemeinden mit Dienststellenausschuss; bis 100 Dienstnehmer 3 und 2, bis 2 000 5 und 4,
    darüber 9 und 8. `none` ohne Dienststellenausschuss. @key p47/abs1 @key p47/abs2/satz1 @key p47/abs2/strich1 @key p47/abs2/strich2 @key p47/abs2/strich3 -/
def kommission (dienstnehmer : Nat) (ausschussBesteht : Bool) : Option Sitze :=
  if !ausschussBesteht then none
  else if dienstnehmer ≤ 100 then some ⟨3, 2⟩
  else if dienstnehmer ≤ 2000 then some ⟨5, 4⟩
  else some ⟨9, 8⟩

/-- § 48 Abs 1: Einberufung spätestens eine Woche vor der Sitzung. @key p48/abs1/satz1 -/
def kommissionEinberufungRechtzeitig (sitzung einberufung : Datum) : Wertung :=
  if Datum.lt sitzung inkraft then .offen else spaetestensVor sitzung einberufung 7

/-- § 48 Abs 1 Satz 2: Verlangt wenigstens ein Drittel der Dienstgeber- **oder** der Dienstnehmervertreter unter Angabe des Grundes die
    Sitzung, ist sie innerhalb von zwei Wochen einzuberufen. `none` bei unmöglichen Zahlen. @key p48/abs1/satz2 -/
def kommissionVerlangenGenuegt (dg dgGesamt dn dnGesamt : Nat) (grund : Wertung) : Option Wertung :=
  if dgGesamt < dg ∨ dnGesamt < dn ∨ dgGesamt = 0 ∨ dnGesamt = 0 then none
  else some (Wertung.und (Wertung.ofBool (decide (dgGesamt ≤ 3 * dg ∨ dnGesamt ≤ 3 * dn))) grund)

/-- § 48 Abs 1 Satz 2: auf Verlangen innerhalb von zwei Wochen einzuberufen. @key p48/abs1/satz2 -/
def kommissionEinberufungNachVerlangen (verlangen einberufung : Datum) : Wertung :=
  if Datum.lt verlangen inkraft ∨ Datum.lt einberufung verlangen = true then .offen
  else rechtzeitigMitOderOhneVerschiebung (verlangen.plusTage 14) einberufung

/-- § 50 Abs 1: beschlussfähig, wenn je mindestens die Hälfte beider Seiten anwesend ist. @key p50/abs1 -/
def kommissionBeschlussfaehig (dg dn : Nat) (s : Sitze) : Option Bool :=
  if s.dienstgeber < dg ∨ s.dienstnehmer < dn then none
  else some (decide (s.dienstgeber ≤ 2 * dg ∧ s.dienstnehmer ≤ 2 * dn))

/-- § 50 Abs 2 und 4: Entscheidet das zuständige Organ des Dienstgebers (endgültig)? Ja, wenn in der Kommission keine Einigung erzielt
    wird (Abs 2, `ohneEinigung`), oder wenn innerhalb von drei Monaten kein gültiger Beschluss zustande kommt (Abs 4). `befassung` ist
    der Beginn der drei Monate (Eingabe, siehe Kopf), `beschluss` der Tag eines gültigen Beschlusses (`none`: keiner bis `heute`). Am
    letzten Tag läuft die Frist noch; bis zum verschobenen Tag `offen`. @key p50/abs2 @key p50/abs4 -/
def dienstgeberEntscheidet (befassung heute : Datum) (beschluss : Option Datum) (ohneEinigung : Wertung) : Wertung :=
  if Datum.lt befassung inkraft ∨ Datum.lt heute befassung = true ∨ beschluss.any (Datum.lt · befassung) = true then .offen
  else
    let inFrist := fun t => rechtzeitigMitOderOhneVerschiebung (befassung.plusMonate 3) t
    let ablauf := match beschluss with
      | some b => Wertung.und (Wertung.nicht (inFrist b)) (Wertung.nicht (inFrist heute))
      | none => Wertung.nicht (inFrist heute)
    Wertung.oder ohneEinigung ablauf

/-- **Die Ausnahme des § 10 Abs 3 gilt nur für die Ziffern 4 und 11:** bei jeder anderen Ziffer entbindet Unaufschiebbarkeit allein nicht. -/
theorem stmkgpvg_unaufschiebbar_nur_z4_z11 (z : Nat) (u : Wertung) (h1 : 1 ≤ z) (h2 : z ≤ 13) (h4 : z ≠ 4) (h11 : z ≠ 11) :
    einvernehmenVorher z .nein u = some .ja := by
  unfold einvernehmenVorher
  have h : ¬(z = 0 ∨ 13 < z) := by omega
  have h' : ¬(z = 4 ∨ z = 11) := by omega
  simp [h, h', Wertung.oder, Wertung.nicht]

/-- Beispiele zu Abs 3 und 8: Diensteinteilungen (Z 4) unaufschiebbar: kein Einvernehmen vorher; Beförderungen (Z 7): doch; bei
    drohender Gefahr nie. Besteht ein Zentralausschuss, ist er zuständig, außer beim Urlaubsplan. -/
theorem stmkgpvg_zustaendig_beispiele :
    einvernehmenVorher 4 .nein .ja = some .nein ∧ einvernehmenVorher 7 .nein .ja = some .ja ∧
    einvernehmenVorher 7 .ja .nein = some .nein ∧ einvernehmenVorher 11 .offen .nein = some .offen ∧
    einvernehmenVorher 14 .nein .nein = none ∧
    zustaendig .kenntnis true = .zentralausschuss ∧ zustaendig .kenntnis false = .dienststellenausschuss ∧
    zustaendig .urlaubseinteilung true = .dienststellenausschuss ∧ kommissionZuBefassen true .nein .nein = some .ja ∧ kommissionZuBefassen false .nein .nein = none ∧
    kommissionZuBefassen true .nein .ja = some .nein := by
  decide

set_option maxRecDepth 100000 in
/-- Fristen: Entscheidung am 28. Mai 2027: Befassung am 14. Mai rechtzeitig, am 15. Mai nicht. Mitteilung am 1. März 2027: Einspruch am
    15. März rechtzeitig, am 16. März zu spät; ohne Begründung nie vorzulegen. -/
theorem stmkgpvg_einspruch_frist :
    befassungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 14⟩ .nein = .ja ∧ befassungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 15⟩ .nein = .nein ∧
    befassungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 27⟩ .ja = .ja ∧
    einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ .ja .nein = .ja ∧ einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ .ja .nein = .nein ∧
    einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .nein .nein = .nein ∧
    urlaubsplanRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 4, 30⟩ .ja = .ja ∧ urlaubsplanRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 1⟩ .ja = .nein ∧
    urlaubsplanRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 1⟩ .nein = .ja ∧ einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .ja .ja = .nein := by
  decide

/-- Kommissionsgröße an den Stufen 100, 101, 2 000, 2 001; Beschlussfähigkeit verlangt beide Seiten. -/
theorem stmkgpvg_kommission_groesse :
    kommission 100 true = some ⟨3, 2⟩ ∧ kommission 101 true = some ⟨5, 4⟩ ∧ kommission 2000 true = some ⟨5, 4⟩ ∧
    kommission 2001 true = some ⟨9, 8⟩ ∧ kommission 50 false = none ∧
    kommissionBeschlussfaehig 3 2 ⟨5, 4⟩ = some true ∧ kommissionBeschlussfaehig 2 4 ⟨5, 4⟩ = some false ∧
    kommissionBeschlussfaehig 5 1 ⟨5, 4⟩ = some false ∧ kommissionBeschlussfaehig 6 1 ⟨5, 4⟩ = none := by
  decide

set_option maxRecDepth 100000 in
/-- Sitzung am 28. Mai 2027: Einberufung am 21. rechtzeitig, am 22. nicht. Ein Drittel einer Seite genügt für das Verlangen. Befassung am
    1. März 2027: am 1. Juni entscheidet noch nicht der Dienstgeber, am 2. Juni schon, außer es liegt ein rechtzeitiger Beschluss vor; ohne Einigung entscheidet er
    sofort. -/
theorem stmkgpvg_kommission_fristen :
    kommissionEinberufungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 21⟩ = .ja ∧
    kommissionEinberufungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 22⟩ = .nein ∧
    kommissionVerlangenGenuegt 0 5 2 4 .ja = some .ja ∧
    kommissionEinberufungNachVerlangen ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ kommissionEinberufungNachVerlangen ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧ kommissionVerlangenGenuegt 1 5 1 4 .ja = some .nein ∧
    dienstgeberEntscheidet ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ none .nein = .nein ∧
    dienstgeberEntscheidet ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ none .nein = .ja ∧
    dienstgeberEntscheidet ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ (some ⟨2027, 5, 3⟩) .nein = .nein ∧
    dienstgeberEntscheidet ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 30⟩) .ja = .ja := by
  decide

set_option maxRecDepth 100000 in
/-- Ab dem 1. Jänner 2000 gerechnet; Handeln am selben Tag ist möglich. -/
theorem stmkgpvg_mitwirkung_fristraender :
    einspruchVorzulegen ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ .ja .nein = .offen ∧
    einspruchVorzulegen ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ .ja .nein = .ja ∧
    kommissionEinberufungNachVerlangen ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ = .offen ∧
    kommissionEinberufungNachVerlangen ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = .ja ∧
    dienstgeberEntscheidet ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ none .nein = .offen ∧
    dienstgeberEntscheidet ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ (some ⟨2000, 1, 1⟩) .nein = .nein := by
  decide +kernel

end AustrianLawLean.StmkGPVG.Mitwirkung
