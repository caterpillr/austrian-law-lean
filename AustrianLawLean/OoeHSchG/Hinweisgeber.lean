import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Hinweis-Schutzgesetz: Meldestellen, Fristen, Schutz und Strafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 20001208, Stand 30. Dezember 2026 (Dokumentnummern `LOO…`). Die Regeln dieses
Moduls stehen seit 23. November 2022 unverändert im Wortlaut der gelesenen Fassung; § 22 (Verweise) hat die Fassung LGBl. Nr. 59/2024
(`LOO40025111`) und ist hier nicht Gegenstand.

Fassung: Gesetzesnummer `20001208`, § 4 (`LOO40023665`), § 17 (`LOO40023678`).

Zitate (Auszüge, im RIS geprüft):
* § 5 Abs 2 Z 1 (`LOO40023666`): „mit Ausnahme jener Gemeinden mit weniger als 10.000 Einwohnerinnen bzw. Einwohnern oder weniger als 50 Dienstnehmerinnen bzw. Dienstnehmern“.
* § 5 Abs 2 Z 2 (`LOO40023666`): „mit Ausnahme jener Gemeindeverbände mit weniger als 50 Dienstnehmerinnen bzw. Dienstnehmer“.
* § 6 Abs 3 Z 2 (`LOO40023667`): „die Entgegennahme einer Meldung innerhalb von sieben Tagen nach ihrem Eingang schriftlich zu bestätigen“.
* § 6 Abs 4 (`LOO40023667`): „spätestens drei Monate ab der Bestätigung des Eingangs einer Meldung oder wenn der Eingang nicht bestätigt wurde, drei Monate nach Ablauf der Frist von sieben Tagen nach Eingang der Meldung“.
* § 9 Abs 2 Z 6 (`LOO40023670`): „spätestens drei Monate, in hinreichend begründeten Fällen sechs Monate, nach dem Eingang der Meldung“.
* § 19 Abs 2 (`LOO40023680`): „binnen sechs Monaten ab Kenntnis der Vergeltungsmaßnahme“.
* § 20 Abs 1 (`LOO40023681`): „mit einer Geldstrafe bis zu 5.000 Euro, im Wiederholungsfall bis zu 10.000 Euro“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Abgrenzung zum Bund:** Ein privater Arbeitgeber, der nicht zu den hier genannten Rechtsträgern gehört, und Bundesstellen fallen nicht unter
dieses Landesgesetz; für sie gilt das HinweisgeberInnenschutzgesetz (HSchG) des Bundes (§ 2 und § 3 Abs 1: Unternehmen und juristische Personen
des öffentlichen Sektors, siehe `HSchG`).

## Geltungsbeginn

§ 23 Abs 1: Das Gesetz gilt seit dem Ablauf des Tages der Kundmachung im Landesgesetzblatt (November 2022). § 23 Abs 2: Juristische Personen
mit 50 bis 249 Arbeitnehmern mussten bis 17. Dezember 2023 ein internes Meldesystem einrichten. Diese Übergangsfrist ist abgelaufen; das
Modul rechnet sie nicht mehr. Die Pflicht selbst gilt für die Rechtsträger nach § 5 Abs 2 seither.

## Rechtsprechung

Abgefragt am 30. Dezember 2026 über den Titel des Gesetzes (Vwgh, Lvwg, Vfgh): keine Entscheidung zu § 5, § 6, § 9, § 19 oder § 20.

## Befunde

* **Gemeindeverbände ohne Einwohnerklausel:** Anders als Kärnten (§ 7 Abs 1 lit c) befreit in Oberösterreich bei Gemeindeverbänden nur die
  Zahl der Dienstnehmer (unter 50), so auch in der Steiermark (§ 8 Abs 1 Z 3). Die Einwohner der Mitgliedsgemeinden sind deshalb keine Eingabe; ein Gemeindeverband mit 50 Dienstnehmern ist pflichtig
  (`ooe_gemeindeverband_grenze`).
* **Die Rückmeldefrist beginnt nicht überall gleich:** Intern zählt sie ab der Bestätigung, bei fehlender Bestätigung ab dem Ablauf der
  sieben Tage. Extern zählt sie ab dem Eingang (§ 9 Abs 2 Z 6). Das Modul rechnet beide Fälle getrennt (`ooe_rueckmeldung_beginn`, `ooe_externe_rueckmeldung`).
* **Fristen für anonyme Meldungen sind nicht geregelt:** Der Wortlaut sagt in § 17 Abs 2 nur, dass keine Pflicht besteht, anonymen Meldungen nachzugehen. Ob die Fristen
  des § 6 Abs 3 und 4 für sie gelten, regelt er nicht: `none` (nicht geregelt), keine Frist (`ooe_anonym_keine_frist`).

**Annahmen und Lesarten:**
* *Lesart (Fristen):* Der Tag des Eingangs wird nicht mitgerechnet; eine Frist in Monaten endet am gleichen Tag des Zielmonats, fehlt er, am
  letzten Tag dieses Monats (`plusMonate`). Ob ein Feiertag das Ende verschiebt, lässt die Lesart offen: beide Enden gelten, dazwischen `offen`.
* *Lesart (§ 9 Abs 2 Z 2):* Der Satz knüpft die Ausnahme bei Gefahr für die Identität wörtlich mit „oder wenn“ an; gelesen ist sie als Ausnahme von der
  Bestätigung wie beim Verzicht (so auch Kärnten und Steiermark). Wörtlich gelesen wäre gerade dann zu bestätigen.
* *Lesart (Einwohner und Dienstnehmer):* Die Zahlen sind Eingaben; § 5 Abs 2 Z 1 nennt keine Zählung und der Durchschnitt nach dem Stichtag
  ist nicht modelliert.

## Nicht modelliert

§ 1 (Gegenstand), § 2 (Begriffe), § 3 (Sachlicher Geltungsbereich, Landesrecht), § 4 (Persönlicher Geltungsbereich, acht Gruppen), § 5 Abs 1
(Land: immer, hier als `land` geführt), § 5 Abs 3 bis 6 (Zugang, Dritte, Landtag, Landesrechnungshof, Landesverwaltungsgericht mit eigenem
System), § 6 Abs 1, 2, 5 (Vertraulichkeit, Benennung, Information), § 7 (Kanäle), § 8 (Zugang zum externen Kanal), § 9 Abs 1, 3, 4 und Abs 2 Z 1, 3 bis 5, 7 bis 11 (Folgemaßnahmen, Weiterleitung), § 10 (externer Kanal), § 11 (Information), § 12 (Evaluierung), § 13 (Offenlegung: nur die Fristen, die hier
gerechnet werden), § 14 (Vertraulichkeit), § 15 (Datenschutz), § 16 (Dokumentation), § 17 Abs 3 (Meldung an die Union), § 18 (Haftungsbefreiung,
Beweislast), § 19 Abs 1 und 3 (Benachteiligungsverbot, Katalog, andere Vorschriften), § 20 Abs 2 (Zuständigkeit der Bezirksverwaltungsbehörde),
§ 21 (eigener Wirkungsbereich der Gemeinden). Die Frist des § 19 Abs 2 ist hier als Anspruch nach Kenntnis geführt (`ooe_anspruch_beispiel`).

@nicht-modelliert 20001208/p17/abs3: Meldung an Stellen der Union unter den gleichen Bedingungen
@nicht-modelliert 20001208/p5/abs3-6: Zugang, Dritte, gemeinsamer Betrieb und eigene Systeme einzelner Organe, ohne Schwelle oder Frist
@nicht-modelliert 20001208/p6/abs1-2: Anforderungen an die Stelle und ihre Besetzung
@nicht-modelliert 20001208/p6/abs5: Informationspflicht ohne Frist
@nicht-modelliert 20001208/p9/abs1: Weisungsfreiheit der externen Stelle
@nicht-modelliert 20001208/p9/abs2/z1: Entgegennahme und Dokumentation, ohne Frist
@nicht-modelliert 20001208/p9/abs2/z3-5: Rückfragen, Folgemaßnahmen und Kontakt ohne Frist
@nicht-modelliert 20001208/p9/abs2/satz1: Einleitungssatz der Aufgabenliste, ohne eigene Regel
@nicht-modelliert 20001208/p9/abs2/z7-11: Folgemaßnahmen, Mitteilung und Weiterleitung ohne die hier gerechnete Frist
@nicht-modelliert 20001208/p9/abs3-4: Ermessen bei Geringfügigkeit und Schulung
@nicht-modelliert 20001208/p19/abs1: Verbot der Vergeltungsmaßnahmen (Wertungen)
@nicht-modelliert 20001208/p19/abs3: Vorrang anderer Benachteiligungsverbote
@nicht-modelliert 20001208/p20/abs2: örtliche Zuständigkeit der Behörde

## Mutationstest (Nacharbeit)

`tools/mutiere.py` über die geänderten Funktionen: Der einzige Überlebende vertauscht die Argumente von `Wertung.und` in `schutzberechtigt`
(kommutativ, gleichwertig).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 9, 17, 19 Abs 2, 20 Oö. Hinweis-Schutzgesetz | `ooe_rueckmeldung_beginn`, `ooe_gemeindeverband_grenze`, `ooe_bestaetigung_grenze`

namespace AustrianLawLean.OoeHSchG.Hinweisgeber

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Zeitliche Geltung -/

/-- `Datum.toTag` zählt die Tage ab dem 1. Jänner 1600 (Grundlagen/Datum.lean); für ältere Jahre schneidet es ab. Die Funktionen, die den Tag prüfen, geben für nicht zählbare Daten `none` oder `offen` aus. `fristEnde` und die Ende-Funktionen prüfen nicht: nur mit zählbaren Daten aufrufen. -/
def zaehlbar (d : Datum) : Bool := 1600 ≤ d.jahr

/-- Tag des Inkrafttretens (Eingänge davor fallen nicht unter das Gesetz). -/
def inkrafttreten : Datum := ⟨2022, 11, 23⟩


/-! ## Interne Meldesysteme: wer ist verpflichtet (§ 5 Abs 2) -/

/-- Rechtsträger nach § 5. Die Zahlen sind Eingaben (Tatsachen, kein Standardwert). -/
inductive Rechtstraeger where
  /-- Das Land (§ 5 Abs 1): immer verpflichtet. -/
  | land
  /-- Eine Gemeinde (§ 5 Abs 2 Z 1), mit ihrer Einwohnerzahl und der Zahl der Dienstnehmer. -/
  | gemeinde (einwohner dienstnehmer : Nat)
  /-- Ein Gemeindeverband (§ 5 Abs 2 Z 2), nur mit der Zahl der Dienstnehmer. -/
  | gemeindeverband (dienstnehmer : Nat)
  /-- Ein durch Landesgesetz eingerichteter Selbstverwaltungskörper (Z 3) oder eine sonstige juristische Person (Z 4), mit der Zahl der Arbeitnehmer. -/
  | sonstige (arbeitnehmer : Nat)

/-- § 5 Abs 2: Ist der Rechtsträger verpflichtet? Ausgenommen sind Gemeinden mit weniger als 10 000 Einwohnern oder weniger als 50 Dienstnehmern,
    Gemeindeverbände und sonstige Körperschaften mit weniger als 50 Dienstnehmern beziehungsweise Arbeitnehmern. `nein` nur bei der Befreiung.
    @key 20001208/p5/abs1
    @key 20001208/p5/abs2 -/
def internePflicht : Rechtstraeger → Wertung
  | .land => .ja
  | .gemeinde e d => if e < 10000 ∨ d < 50 then .nein else .ja
  | .gemeindeverband d => if d < 50 then .nein else .ja
  | .sonstige a => if a < 50 then .nein else .ja

/-- § 5 Abs 2 Z 1, Schwellen: 9 999 Einwohner oder 49 Dienstnehmer befreien, 10 000 und 50 nicht. -/
theorem ooe_gemeinde_grenze :
    internePflicht (.gemeinde 9999 60) = .nein ∧
    internePflicht (.gemeinde 10000 49) = .nein ∧
    internePflicht (.gemeinde 10000 50) = .ja := by decide +kernel

/-- § 5 Abs 2 Z 2: Der Gemeindeverband hängt nur an der Zahl der Dienstnehmer. Mit 50 Dienstnehmern ist er pflichtig; eine
    Einwohnerzahl fragt die Norm, anders als in Kärnten (`KrntHSchG`), nicht. -/
theorem ooe_gemeindeverband_grenze :
    internePflicht (.gemeindeverband 50) = .ja ∧
    internePflicht (.gemeindeverband 49) = .nein := by decide +kernel

/-- Sonstige Rechtsträger: 49 Arbeitnehmer befreien, 50 nicht. -/
theorem ooe_sonstige_grenze :
    internePflicht (.sonstige 49) = .nein ∧ internePflicht (.sonstige 50) = .ja := by decide +kernel

/-! ## Fristen der internen Meldestelle (§ 6 Abs 3 und 4) -/

/-- Eine eingegangene Meldung. `bestaetigt` ist der Tag der Bestätigung, `none` heißt: nicht bestätigt (Tatsache). -/
structure Meldung where
  /-- Tag des Eingangs. -/
  einlangen : Datum
  /-- Anonyme Meldungen: die Fristen des § 6 Abs 3 und 4 sind nicht geregelt (Lesart). -/
  anonym : Bool
  /-- Tag der Bestätigung des Eingangs, falls erfolgt. -/
  bestaetigt : Option Datum

/-- Hilfsfunktion: Aufgerufen nur von Funktionen, die vorher `zaehlbar` prüfen. Das Ende einer Frist mit dem rechnerischen letzten Tag `rechnerisch` (Lesart, siehe Kopf: beide Enden, dazwischen `offen`). -/
def fristEnde (rechnerisch : Datum) : Ende :=
  Ende.aus rechnerisch.toTag (fristendeAvg33 rechnerisch).toTag

/-- § 6 Abs 3 Z 2: Die Entgegennahme ist innerhalb von sieben Tagen nach dem Eingang schriftlich zu bestätigen. `none` bei anonymen Meldungen.
    @key 20001208/p6/abs3 -/
def bestaetigungEnde (m : Meldung) : Option Ende :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none else some (fristEnde (m.einlangen.plusTage 7))

/-- § 6 Abs 4: Ist der Eingang bestätigt, läuft die Rückmeldefrist drei Monate ab dem Tag der Bestätigung. Ist er nicht bestätigt, läuft sie drei
    Monate ab dem Ablauf der sieben Tage nach dem Eingang. Ist dieser siebte Tag ein freier Tag, gelten beide möglichen Starttage (Lesart wie bei
    `fristEnde`): das Ende liegt dann zwischen den beiden Fristen. `none` bei anonymen Meldungen.
    @key 20001208/p6/abs4 -/
def rueckmeldungEnde (m : Meldung) : Option Ende :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none else
  match m.bestaetigt with
  | some d => if !(zaehlbar d) || d.toTag < m.einlangen.toTag then none else some (fristEnde (d.plusMonate 3))
  | none =>
    let frueh := m.einlangen.plusTage 7
    let spaet := fristendeAvg33 frueh
    if frueh.toTag = spaet.toTag then some (fristEnde (frueh.plusMonate 3))
    else some (Ende.offen (fristEnde (frueh.plusMonate 3)).frueh (fristEnde (spaet.plusMonate 3)).spaet)

/-- Ist die Rückmeldung am Tag `tag` noch rechtzeitig? `none` bei anonymen Meldungen. -/
def rueckmeldungRechtzeitig (m : Meldung) (tag : Datum) : Option Wertung :=
  (rueckmeldungEnde m).map (fun e => if zaehlbar tag then e.rechtzeitig tag.toTag else .offen)

/-- Ist die Bestätigung am Tag `tag` noch rechtzeitig? `none` bei anonymen Meldungen. -/
def bestaetigungRechtzeitig (m : Meldung) (tag : Datum) : Option Wertung :=
  (bestaetigungEnde m).map (fun e => if zaehlbar tag then e.rechtzeitig tag.toTag else .offen)

/-- Eingang am Samstag, 31. Jänner 2026, nicht bestätigt: Der siebte Tag ist Samstag, 7. Februar, der nächste Werktag Montag, 9. Februar. Die Frist endet also zwischen Donnerstag, 7. Mai und Montag, 11. Mai 2026 (`offen` dazwischen). -/
theorem ooe_rueckmeldung_offen_wochenende :
    rueckmeldungRechtzeitig ⟨⟨2026, 1, 31⟩, false, none⟩ ⟨2026, 5, 7⟩ = some .ja ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 1, 31⟩, false, none⟩ ⟨2026, 5, 8⟩ = some .offen ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 1, 31⟩, false, none⟩ ⟨2026, 5, 12⟩ = some .nein := by decide +kernel

/-- Beispiel: Eingang am 2. März 2026, bestätigt am 5. März: Die Rückmeldung ist bis 5. Juni 2026 fällig, am 6. Juni zu spät. -/
theorem ooe_rueckmeldung_beginn :
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩ ⟨2026, 6, 5⟩ = some .ja ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩ ⟨2026, 6, 6⟩ = some .nein ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false, none⟩ ⟨2026, 6, 9⟩ = some .ja ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false, none⟩ ⟨2026, 6, 10⟩ = some .nein := by decide +kernel

/-- Eine Bestätigung vor dem Eingang ist unmöglich: keine Antwort. -/
theorem ooe_bestaetigt_vor_eingang :
    rueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 1, 5⟩⟩ = none := by decide +kernel

/-- Bestätigung: Eingang am Montag, 2. März 2026, bis Montag, 9. März 2026. Am 10. März zu spät. -/
theorem ooe_bestaetigung_grenze :
    bestaetigungRechtzeitig ⟨⟨2026, 3, 2⟩, false, none⟩ ⟨2026, 3, 9⟩ = some .ja ∧
    bestaetigungRechtzeitig ⟨⟨2026, 3, 2⟩, false, none⟩ ⟨2026, 3, 10⟩ = some .nein := by decide +kernel

/-- Anonyme Meldungen: `none` heißt ‚nicht geregelt‘, nicht ‚keine Frist‘. -/
theorem ooe_anonym_keine_frist :
    bestaetigungEnde ⟨⟨2026, 3, 2⟩, true, none⟩ = none ∧
    rueckmeldungEnde ⟨⟨2026, 3, 2⟩, true, none⟩ = none := by decide +kernel

/-! ## Externe Meldestelle (§ 9 Abs 2 Z 6) -/

/-- § 9 Abs 2 Z 6: Die Rückmeldung ist spätestens drei Monate nach dem Eingang zu erstatten, in hinreichend begründeten Fällen sechs Monate.
    Anders als intern zählt der Eingang und nicht die Bestätigung. `begruendet` ist die Wertung der Begründung; `offen` ergibt ein Ende zwischen
    beiden Fristen.
    @key 20001208/p9/abs2/z6 -/
def externeRueckmeldungEnde (m : Meldung) (begruendet : Wertung) : Option Ende :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none else some <|
  match begruendet with
  | .ja => fristEnde (m.einlangen.plusMonate 6)
  | .nein => fristEnde (m.einlangen.plusMonate 3)
  | .offen => Ende.offen (fristEnde (m.einlangen.plusMonate 3)).frueh (fristEnde (m.einlangen.plusMonate 6)).spaet

/-- Extern ohne Begründung: Eingang 2. März 2026, Rückmeldung bis 2. Juni 2026. Mit Begründung bis 2. September 2026; eine offene Begründung
    lässt die Tage dazwischen offen. -/
theorem ooe_externe_rueckmeldung :
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .nein).map (fun e => e.rechtzeitig (⟨2026, 6, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .nein).map (fun e => e.rechtzeitig (⟨2026, 6, 3⟩ : Datum).toTag) = some .nein ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .ja).map (fun e => e.rechtzeitig (⟨2026, 9, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 7, 1⟩ : Datum).toTag) = some .offen := by decide +kernel

/-- Extern wie intern: anonyme Meldungen und Eingänge vor dem Inkrafttreten geben `none`. -/
theorem ooe_extern_nicht_geregelt :
    externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, true, none⟩ .nein = none ∧
    externeRueckmeldungEnde ⟨⟨2021, 3, 2⟩, false, none⟩ .nein = none := by decide +kernel

/-! ## Externe Eingangsbestätigung -/

/-- § 9 Abs 2 Z 2: Das Einlangen der Meldung bei der externen Meldestelle ist binnen sieben Tagen zu bestätigen, außer die hinweisgebende Person hat sich
    ausdrücklich dagegen ausgesprochen (`verzicht`) oder es besteht hinreichender Grund zur Annahme, dass die Bestätigung den Schutz ihrer
    Identität beeinträchtigen würde (`identitaetGefaehrdet`). `ja`: zu bestätigen; `nein`: davon ist abzusehen; `none`: nicht geregelt (anonyme
    Meldung oder Eingang vor dem Inkrafttreten).
    @key 20001208/p9/abs2/z2 -/
def externeBestaetigungPflicht (m : Meldung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Wertung :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none
  else some (Wertung.und (Wertung.ofBool (!verzicht)) (Wertung.nicht identitaetGefaehrdet))

/-- § 9 Abs 2 Z 2: Ende der sieben Tage ab dem Einlangen (nur die Obergrenze; „unverzüglich“ prüft das Modell nicht). `none`, wenn nicht zu bestätigen oder
    nicht geregelt; warum, sagt `externeBestaetigungPflicht`.
    @key 20001208/p9/abs2/z2 -/
def externeBestaetigungEnde (m : Meldung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Ende :=
  match externeBestaetigungPflicht m verzicht identitaetGefaehrdet with
  | some .ja | some .offen => some (fristEnde (m.einlangen.plusTage 7))
  | _ => none

/-- Eingang am 2. März 2026: zu bestätigen, bis 9. März; mit Verzicht oder Gefahr für die Identität nicht; ist die Gefahr offen, ist offen. -/
theorem ooe_externe_bestaetigung :
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ false .nein = some .ja ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ true .nein = some .nein ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ false .ja = some .nein ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false, none⟩ false .offen = some .offen ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, true, none⟩ false .nein = none ∧
    externeBestaetigungPflicht ⟨⟨2022, 11, 22⟩, false, none⟩ false .nein = none ∧
    externeBestaetigungPflicht ⟨⟨2022, 11, 23⟩, false, none⟩ false .nein = some .ja ∧
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ false .nein).map (fun e => e.rechtzeitig (⟨2026, 3, 9⟩ : Datum).toTag) = some .ja ∧
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ false .nein).map (fun e => e.rechtzeitig (⟨2026, 3, 10⟩ : Datum).toTag) = some .nein ∧
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ false .offen).map (fun e => e.rechtzeitig (⟨2026, 3, 9⟩ : Datum).toTag) = some .ja ∧
    externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false, none⟩ true .nein = none := by decide +kernel

/-! ## Voraussetzungen des Schutzes -/

/-- § 17 Abs 1 und 2 mit § 4 Abs 1: Ist die Person bei einer Meldung schutzberechtigt? Nötig sind Informationen aus dem beruflichen Zusammenhang (`beruflich`) und zum
    Zeitpunkt der Meldung hinreichender Grund zur Annahme, dass sie wahr sind (`wahrAnzunehmen`) und Verstöße im Geltungsbereich des Gesetzes
    betreffen (`geltungAnzunehmen`). Anonyme haben den Schutz, wenn ihre Identität ohne ihr Zutun bekannt wird (§ 17 Abs 2); für den anderen Fall sagt der Text nicht „nur dann“, deshalb `offen`. Offenlegungen haben weitere Voraussetzungen und sind hier nicht gemeint.
    @key 20001208/p17/abs1
    @key 20001208/p17/abs2 -/
def schutzberechtigt (beruflich wahrAnzunehmen geltungAnzunehmen : Wertung) (anonym identitaetBekannt : Bool) : Wertung :=
  let grund := Wertung.und beruflich (Wertung.und wahrAnzunehmen geltungAnzunehmen)
  if anonym && !identitaetBekannt then (if grund = .nein then .nein else .offen) else grund

/-- Alle drei Voraussetzungen tragen den Schutz, jede fehlende verneint ihn; anonym gilt das erst, wenn die Identität ohne eigenes Zutun bekannt
    wird. -/
theorem ooe_schutz :
    schutzberechtigt .ja .ja .ja false false = .ja ∧
    schutzberechtigt .nein .ja .ja false false = .nein ∧
    schutzberechtigt .ja .nein .ja false false = .nein ∧
    schutzberechtigt .ja .ja .nein false false = .nein ∧
    schutzberechtigt .ja .offen .ja false false = .offen ∧
    schutzberechtigt .ja .ja .ja true false = .offen ∧
    schutzberechtigt .nein .ja .ja true false = .nein ∧
    schutzberechtigt .ja .ja .ja true true = .ja ∧
    schutzberechtigt .ja .nein .ja true true = .nein := by decide +kernel

/-! ## Schutz (§ 19 Abs 2) und Strafen (§ 20 Abs 1) -/

/-- § 19 Abs 2: Die benachteiligte Person kann binnen sechs Monaten ab Kenntnis der Vergeltungsmaßnahme Wiederherstellung und Ersatz verlangen.
    Der Tag der Kenntnis zählt nicht mit (Lesart). Die Fassung ist seit der Kundmachung unverändert.
    @key 20001208/p19/abs2 -/
def anspruchRechtzeitig (kenntnis tag : Datum) : Wertung :=
  if !(zaehlbar kenntnis && zaehlbar tag) || kenntnis.toTag < inkrafttreten.toTag then .offen
  else (fristEnde (kenntnis.plusMonate 6)).rechtzeitig tag.toTag

/-- Beispiel: Kenntnis am 2. März 2026, Anspruch bis 2. September 2026. -/
theorem ooe_anspruch_beispiel :
    anspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja ∧
    anspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .nein := by decide +kernel

/-- § 20 Abs 1: Geldstrafe bis zu 5 000 Euro, im Wiederholungsfall bis zu 10 000 Euro, in Cent. Höchstbeträge.
    @key 20001208/p20/abs1 -/
def hoechststrafeCent (wiederholt : Bool) : Nat :=
  if wiederholt then 1000000 else 500000

/-- Ausgewiesen (entfaltet nur die Definition): Die Wiederholung verdoppelt die Höchststrafe. -/
theorem ooe_strafe_doppelt :
    hoechststrafeCent false = 500000 ∧
    hoechststrafeCent true = 2 * hoechststrafeCent false := by decide

end AustrianLawLean.OoeHSchG.Hinweisgeber
