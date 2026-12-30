import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Hinweisgeberschutzgesetz (StHSchG): Meldestellen, Fristen, Schutz und Strafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001699, Stand 30. Dezember 2026 (Dokumentnummern `LST…`). Die Regeln der
§§ 8, 11, 16 und 25 stehen seit 21. Juni 2022 unverändert in der gelesenen Fassung. § 20 hat die Fassung LGBl. Nr. 19/2026
(`LST40035814`); § 20 Abs 7 gilt seit 27. Februar 2026 (§ 27 Abs 2). Die frühere Fassung von § 20 (bis 26. Februar 2026) ist nicht gelesen.

Fassung: Gesetzesnummer `20001699`, § 2 (`LST40029378`), § 3 (`LST40029379`), § 4 (`LST40029380`).

Zitate (Auszüge, im RIS geprüft):
* § 8 Abs 1 Z 2 (`LST40029384`): „Gemeinden mit mindestens 10 000 Einwohnerinnen/Einwohnern“.
* § 8 Abs 1 Z 3 und 4 (`LST40029384`): „Gemeindeverbände mit mindestens 50 Dienstnehmerinnen/Dienstnehmern“ und „mit mindestens 50 Arbeitnehmerinnen/Arbeitnehmern“.
* § 11 Abs 2 (`LST40029387`): „Das Einlangen einer Meldung ist binnen sieben Tagen ab ihrem Einlangen schriftlich zu bestätigen.“
* § 11 Abs 5 (`LST40029387`): „Eine Rückmeldung hat spätestens drei Monate nach dem Einlangen der Meldung zu erfolgen.“
* § 16 Abs 7 (`LST40029392`): „In hinreichend begründeten Fällen kann die Rückmeldung binnen sechs Monaten nach dem Einlangen der Meldung erfolgen.“
* § 20 Abs 1 (`LST40035814`): „spätestens binnen drei Monaten ab Kenntnis der ergriffenen Maßnahme“.
* § 20 Abs 2 (`LST40035814`): „binnen sechs Monaten ab Kenntnis der ergriffenen Maßnahme“.
* § 20 Abs 7 (`LST40035814`): „soweit sie hinreichenden Grund zur Annahme haben, dass die Meldung oder Offenlegung notwendig war“.
* § 21 Abs 9 (`LST40029397`): „dreißig Jahre und darüber hinaus so lange aufzubewahren“.
* § 25 Abs 2 (`LST40029401`): „mit einer Geldstrafe bis zu 5 000 Euro, im Wiederholungsfall mit 10 000 Euro“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Abgrenzung zum Bund:** Ein privater Arbeitgeber, der nicht zu den hier genannten Rechtsträgern gehört, und Bundesstellen fallen nicht unter
dieses Landesgesetz; für sie gilt das HinweisgeberInnenschutzgesetz (HSchG) des Bundes (§ 2 und § 3 Abs 1: Unternehmen und juristische Personen
des öffentlichen Sektors, siehe `HSchG`).

## Geltungsbeginn

§ 26 Abs 1: Das Gesetz trat am 21. Juni 2022 in Kraft. § 26 Abs 2: Die Systeme waren binnen zwei Monaten einzurichten (abgelaufen). § 27 Abs 1:
§ 25a gilt seit 1. September 2025. § 27 Abs 2: § 20 Abs 7 gilt seit 27. Februar 2026. Für § 20 Abs 1 und 2 ist die frühere Fassung nicht gelesen; eine Kenntnis vor dem
27. Februar 2026 ist deshalb `offen` (`unwirksamkeitRechtzeitig`, `schadenersatzRechtzeitig`). § 27 Abs 2 setzt neben dem Inhaltsverzeichnis nur § 20 Abs 7 neu in Kraft;
das spricht dafür, dass Abs 1 und 2 unverändert sind, gelesen ist es nicht. Für § 20 Abs 7 gilt dasselbe (`geheimhaltungsfreiheit`).

## Rechtsprechung

Abgefragt am 30. Dezember 2026 über den Titel des Gesetzes (Vwgh, Lvwg, Vfgh): keine Entscheidung zu § 8, § 11, § 16, § 20 oder § 21.

## Befunde

* **Gemeinden nur nach der Einwohnerzahl:** Anders als Kärnten und Oberösterreich kennt § 8 Abs 1 Z 2 keine Dienstnehmer-Klausel. Eine
  Gemeinde mit 12 000 Einwohnern und 20 Dienstnehmern ist hier pflichtig, in Kärnten nicht (`stmk_gemeinde_ohne_dienstnehmerklausel`).
* **Dienstrechtliche Frist von drei Monaten:** Wer als Landes-, Gemeinde- oder Gemeindeverbandsbediensteter die Unwirksamkeit einer Maßnahme
  geltend machen will, muss das binnen drei Monaten ab Kenntnis tun (§ 20 Abs 1); der Schadenersatz binnen sechs Monaten (Abs 2). Das
  Modul rechnet beide getrennt (`stmk_anspruch_beispiel`).
* **Aufbewahrung ist eine Mindestfrist:** § 21 Abs 9 verlangt dreißig Jahre und darüber hinaus, solange die Erforderlichkeit besteht. Vor Ablauf von dreißig Jahren darf nicht gelöscht werden (`stmk_loeschen_beispiel`).

**Annahmen und Lesarten:**
* *Lesart (Fristen):* Der Tag des Einlangens oder der Kenntnis wird nicht mitgerechnet; eine Frist in Monaten endet am gleichen Tag des
  Zielmonats, fehlt er, am letzten Tag dieses Monats (`plusMonate`). Ob ein Feiertag das Ende verschiebt, bleibt offen: beide Enden gelten,
  dazwischen `offen` (`fristEnde`).
* *Lesart (§ 21 Abs 9):* die dreißig Jahre laufen ab der letztmaligen Verarbeitung oder Übermittlung (`letzteVerarbeitung` meint beides) und enden am gleichen Tag des dreißigsten Jahres (`plusJahre`); die
  Erforderlichkeit ist eine Wertung.
* *Lesart (§ 21):* Beide Absätze mit der Nummer 9 stehen so im Landesgesetzblatt (LGBl. Nr. 42/2022); der erste schließt Rechte der betroffenen
  Personen aus, der zweite regelt die Aufbewahrung.
* *Lesart (Gemeinden):* Die Einwohnerzahl nach § 15 Abs 2 und 2a der Gemeindeordnung 1967 ist eine Eingabe.
* *Lesart (anonyme Meldungen):* Nach § 3 Abs 6 gilt das Gesetz für anonyme Meldungen nur für den Schutz, wenn die Identität ohne eigenes Zutun bekannt wird
  und Schutzwürdigkeit nach § 4 besteht; § 11 Abs 1 Satz 2 nennt sie für die Folgemaßnahmen. Bestätigung und Rückmeldung sind für sie `none` (nicht geregelt).

## Nicht modelliert

§ 1 (Ziel), § 2 (Begriffe), § 3 Abs 1 bis 4 (Sachlicher Geltungsbereich als Eingabe; Abs 5 ist eine Eingabe von `geheimhaltungsfreiheit`), § 4 Abs 2 (Meldung an die Union) und Abs 3 (Ablehnung falscher Meldungen), § 5 (Vertraulichkeit),
§ 6 (Dokumentation), § 7 (Offenlegung: nur mittelbar, über die Fristen), § 9 (Zugang), § 10 (Anforderungen, Abs 3 Vertraulichkeit), § 11 Abs 3
und 4 (Prüfung, Ablehnung), § 12 (Informationspflicht), § 13 (Externe Meldestelle: Bestellung, Ruhen), § 14 (Zugang zum externen Kanal),
§ 15 (Aufgaben), § 16 Abs 1 und 3 bis 6 (Form, Prüfung, Geringfügigkeit, wiederholte Meldungen), § 17 (Informationspflicht), § 18 (Evaluierung), § 19
(Benachteiligungsverbot: Katalog), § 20 Abs 3 bis 6 und 8 (Beweislast, Dienstbehörde, Höhe der Entschädigung, Haftung), § 21 Abs 1 bis 8 (Verarbeitung, Datenkategorien), § 22 bis § 25a (Verweise, Eigener Wirkungsbereich, Personenbezeichnungen). Die Wirkung von § 20 Abs 9 (Verzicht auf die
Rechte durch Vertrag ausgeschlossen) ist nicht modelliert.

@nicht-modelliert 20001699/p3/abs1-4: Sachlicher Geltungsbereich (Unionsrechtsbereiche); geht als Wertung in `schutzberechtigt` ein
@nicht-modelliert 20001699/p3/abs5: unberührte Vorschriften, als Eingabe von `geheimhaltungsfreiheit`
@nicht-modelliert 20001699/p4/abs2: Meldung an Stellen der Union unter den gleichen Voraussetzungen
@nicht-modelliert 20001699/p4/abs3: Ablehnung offenkundig falscher Meldungen mit Hinweis auf Haftung und Strafe
@nicht-modelliert 20001699/p8/abs2: Organisation der internen Systeme, gemeinsamer Betrieb und Dritte, ohne Schwelle für die Pflicht
@nicht-modelliert 20001699/p11/abs1: Aufgaben der Stelle ohne Frist
@nicht-modelliert 20001699/p11/abs3-4: Rückfragen und Prüfung der Meldung (Ermessen)
@nicht-modelliert 20001699/p16/abs1: Form der Meldung
@nicht-modelliert 20001699/p16/abs3-6: Prüfung der Meldung (Verfahren und Ermessen)
@nicht-modelliert 20001699/p16/abs8-9: Weiterleitung und Unterstützung ohne Frist
@nicht-modelliert 20001699/p20/abs3-4: Beweislast und Zuständigkeit der Dienstbehörde
@nicht-modelliert 20001699/p20/abs6: Höhe der Entschädigung ist eine Wertung
@nicht-modelliert 20001699/p20/abs8: Haftungsbefreiung setzt Schutzwürdigkeit nach § 4 voraus, eine Wertung
@nicht-modelliert 20001699/p20/abs9: Unabdingbarkeit, ohne Rechnung
@nicht-modelliert 20001699/p21/abs1-8: Datenschutzrechtliche Verantwortlichkeit und Datenarten
@nicht-modelliert 20001699/p25/abs1: Tatbestände der Verwaltungsübertretung (Wertungen)

## Mutationstest (Nacharbeit)

`tools/mutiere.py` über die geänderten Funktionen: Überlebende vertauschen nur die Argumente von `Wertung.und` oder `Wertung.oder`
(`schutzberechtigt`, `geheimhaltungsfreiheit`, `betroffenenrechteAusgeschlossen`; kommutativ, gleichwertig).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 8, 11, 16, 20, 21 Abs 9, 25 Steiermärkisches Hinweisgeberschutzgesetz | `stmk_gemeinde_ohne_dienstnehmerklausel`, `stmk_rueckmeldung_grenze`, `stmk_anspruch_beispiel`, `stmk_loeschen_beispiel`

namespace AustrianLawLean.StmkHSchG.Hinweisgeber

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Zeitliche Geltung -/

/-- `Datum.toTag` zählt die Tage ab dem 1. Jänner 1600 (Grundlagen/Datum.lean); für ältere Jahre schneidet es ab. Die Funktionen, die den Tag prüfen, geben für nicht zählbare Daten `none` oder `offen` aus. `fristEnde` und die Ende-Funktionen prüfen nicht: nur mit zählbaren Daten aufrufen. -/
def zaehlbar (d : Datum) : Bool := 1600 ≤ d.jahr

/-- Tag des Inkrafttretens (Eingänge davor fallen nicht unter das Gesetz). -/
def inkrafttreten : Datum := ⟨2022, 6, 21⟩


/-! ## Interne Hinweisgebersysteme: wer ist verpflichtet (§ 8 Abs 1) -/

/-- Rechtsträger nach § 8 Abs 1. Die Zahlen sind Eingaben. -/
inductive Rechtstraeger where
  /-- Das Land (§ 8 Abs 1 Z 1): immer verpflichtet. -/
  | land
  /-- Eine Gemeinde mit ihrer Einwohnerzahl (§ 8 Abs 1 Z 2). Die Zahl der Dienstnehmer spielt keine Rolle. -/
  | gemeinde (einwohner : Nat)
  /-- Ein Gemeindeverband mit seiner Zahl der Dienstnehmer (§ 8 Abs 1 Z 3). -/
  | gemeindeverband (dienstnehmer : Nat)
  /-- Ein durch Landesgesetz eingerichteter Selbstverwaltungskörper oder eine sonstige juristische Person mit ihrer Zahl der Arbeitnehmer
      (§ 8 Abs 1 Z 4). -/
  | sonstige (arbeitnehmer : Nat)

/-- § 8 Abs 1: Ist der Rechtsträger verpflichtet? Verpflichtet sind das Land, Gemeinden mit mindestens 10 000 Einwohnern, Gemeindeverbände und
    sonstige Körperschaften mit mindestens 50 Dienstnehmern beziehungsweise Arbeitnehmern. `nein` nur unterhalb dieser Schwellen.
    @key 20001699/p8/abs1 -/
def interneSystemPflicht : Rechtstraeger → Wertung
  | .land => .ja
  | .gemeinde e => if e < 10000 then .nein else .ja
  | .gemeindeverband d => if d < 50 then .nein else .ja
  | .sonstige a => if a < 50 then .nein else .ja

/-- § 8 Abs 1 Z 2: Eine Gemeinde mit 12 000 Einwohnern ist pflichtig, auch mit nur 20 Dienstnehmern. In Kärnten (§ 7 Abs 1 lit b) wäre sie es
    nicht. Die Schwelle ist scharf: 9 999 befreien, 10 000 nicht. -/
theorem stmk_gemeinde_ohne_dienstnehmerklausel :
    interneSystemPflicht (.gemeinde 12000) = .ja ∧
    interneSystemPflicht (.gemeinde 9999) = .nein ∧
    interneSystemPflicht (.gemeinde 10000) = .ja ∧
    interneSystemPflicht (.gemeindeverband 49) = .nein ∧
    interneSystemPflicht (.gemeindeverband 50) = .ja := by decide +kernel

/-- Sonstige Rechtsträger: 49 Arbeitnehmer befreien, 50 nicht. -/
theorem stmk_sonstige_grenze :
    interneSystemPflicht (.sonstige 49) = .nein ∧ interneSystemPflicht (.sonstige 50) = .ja := by decide +kernel

/-! ## Fristen der internen Meldestelle (§ 11) -/

/-- Eine eingegangene Meldung (Tatsachen). -/
structure Meldung where
  /-- Tag des Einlangens. -/
  einlangen : Datum
  /-- Anonyme Meldungen: der Text regelt keine Bestätigung und keine Rückmeldung (Lesart, siehe Kopf). -/
  anonym : Bool

/-- Hilfsfunktion: Aufgerufen nur von Funktionen, die vorher `zaehlbar` prüfen. Das Ende einer Frist mit dem rechnerischen letzten Tag `rechnerisch` (Lesart: beide Enden, dazwischen `offen`). -/
def fristEnde (rechnerisch : Datum) : Ende :=
  Ende.aus rechnerisch.toTag (fristendeAvg33 rechnerisch).toTag

/-- § 11 Abs 2: Das Einlangen ist binnen sieben Tagen ab dem Einlangen schriftlich zu bestätigen. `none` bei anonymen Meldungen.
    @key 20001699/p11/abs2 -/
def bestaetigungEnde (m : Meldung) : Option Ende :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none else some (fristEnde (m.einlangen.plusTage 7))

/-- § 11 Abs 5: Die Rückmeldung hat spätestens drei Monate nach dem Einlangen zu erfolgen. Intern gibt es keine Verlängerung. `none` bei
    anonymen Meldungen.
    @key 20001699/p11/abs5 -/
def rueckmeldungEnde (m : Meldung) : Option Ende :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none else some (fristEnde (m.einlangen.plusMonate 3))

/-- Ist die Rückmeldung am Tag `tag` rechtzeitig? `none` bei anonymen Meldungen. -/
def rueckmeldungRechtzeitig (m : Meldung) (tag : Datum) : Option Wertung :=
  (rueckmeldungEnde m).map (fun e => if zaehlbar tag then e.rechtzeitig tag.toTag else .offen)

/-- Rückmeldung: Eingang am Montag, 2. März 2026, bis Dienstag, 2. Juni 2026. Am 3. Juni ist sie zu spät. Anonyme Meldungen: `none`. -/
theorem stmk_rueckmeldung_grenze :
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 6, 2⟩ = some .ja ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, true⟩ ⟨2026, 6, 2⟩ = none := by decide +kernel

/-- Bestätigung: Eingang am 2. März 2026, bis 9. März 2026. -/
theorem stmk_bestaetigung_grenze :
    (bestaetigungEnde ⟨⟨2026, 3, 2⟩, false⟩).map (fun e => e.rechtzeitig (⟨2026, 3, 9⟩ : Datum).toTag) = some (.ja) ∧
    (bestaetigungEnde ⟨⟨2026, 3, 2⟩, false⟩).map (fun e => e.rechtzeitig (⟨2026, 3, 10⟩ : Datum).toTag) = some (.nein) := by
  decide +kernel

/-! ## Externe Meldestelle (§ 16 Abs 7) -/

/-- § 16 Abs 7: Die Rückmeldung spätestens drei Monate nach dem Einlangen, in hinreichend begründeten Fällen binnen sechs Monaten. `begruendet`
    ist die Wertung der Begründung; `offen` ergibt ein Ende zwischen beiden Fristen.
    @key 20001699/p16/abs7 -/
def externeRueckmeldungEnde (m : Meldung) (begruendet : Wertung) : Option Ende :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none else some <|
  match begruendet with
  | .ja => fristEnde (m.einlangen.plusMonate 6)
  | .nein => fristEnde (m.einlangen.plusMonate 3)
  | .offen => Ende.offen (fristEnde (m.einlangen.plusMonate 3)).frueh (fristEnde (m.einlangen.plusMonate 6)).spaet

/-- § 16 Abs 7: ohne Begründung bis 2. Juni 2026, mit Begründung bis 2. September 2026; anonym oder vor dem Inkrafttreten `none`. -/
theorem stmk_externe_rueckmeldung :
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false⟩ .nein).map (fun e => e.rechtzeitig (⟨2026, 6, 3⟩ : Datum).toTag) = some .nein ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false⟩ .ja).map (fun e => e.rechtzeitig (⟨2026, 9, 2⟩ : Datum).toTag) = some .ja ∧
    (externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, false⟩ .offen).map (fun e => e.rechtzeitig (⟨2026, 7, 1⟩ : Datum).toTag) = some .offen ∧
    externeRueckmeldungEnde ⟨⟨2026, 3, 2⟩, true⟩ .nein = none ∧
    externeRueckmeldungEnde ⟨⟨2021, 3, 2⟩, false⟩ .nein = none := by decide +kernel

/-! ## Externe Eingangsbestätigung -/

/-- § 16 Abs 2: Das Einlangen der Meldung bei der externen Meldestelle ist binnen sieben Tagen zu bestätigen, außer die hinweisgebende Person hat sich
    ausdrücklich dagegen ausgesprochen (`verzicht`) oder es besteht hinreichender Grund zur Annahme, dass die Bestätigung den Schutz ihrer
    Identität beeinträchtigen würde (`identitaetGefaehrdet`). `ja`: zu bestätigen; `nein`: davon ist abzusehen; `none`: nicht geregelt (anonyme
    Meldung oder Eingang vor dem Inkrafttreten).
    @key 20001699/p16/abs2 -/
def externeBestaetigungPflicht (m : Meldung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Wertung :=
  if m.anonym || not (zaehlbar m.einlangen) || m.einlangen.toTag < inkrafttreten.toTag then none
  else some (Wertung.und (Wertung.ofBool (!verzicht)) (Wertung.nicht identitaetGefaehrdet))

/-- § 16 Abs 2: Ende der sieben Tage ab dem Einlangen (nur die Obergrenze; „unverzüglich“ prüft das Modell nicht). `none`, wenn nicht zu bestätigen oder
    nicht geregelt; warum, sagt `externeBestaetigungPflicht`.
    @key 20001699/p16/abs2 -/
def externeBestaetigungEnde (m : Meldung) (verzicht : Bool) (identitaetGefaehrdet : Wertung) : Option Ende :=
  match externeBestaetigungPflicht m verzicht identitaetGefaehrdet with
  | some .ja | some .offen => some (fristEnde (m.einlangen.plusTage 7))
  | _ => none

/-- Eingang am 2. März 2026: zu bestätigen, bis 9. März; mit Verzicht oder Gefahr für die Identität nicht; ist die Gefahr offen, ist offen. -/
theorem stmk_externe_bestaetigung :
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false⟩ false .nein = some .ja ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false⟩ true .nein = some .nein ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false⟩ false .ja = some .nein ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, false⟩ false .offen = some .offen ∧
    externeBestaetigungPflicht ⟨⟨2026, 3, 2⟩, true⟩ false .nein = none ∧
    externeBestaetigungPflicht ⟨⟨2022, 6, 20⟩, false⟩ false .nein = none ∧
    externeBestaetigungPflicht ⟨⟨2022, 6, 21⟩, false⟩ false .nein = some .ja ∧
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false⟩ false .nein).map (fun e => e.rechtzeitig (⟨2026, 3, 9⟩ : Datum).toTag) = some .ja ∧
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false⟩ false .nein).map (fun e => e.rechtzeitig (⟨2026, 3, 10⟩ : Datum).toTag) = some .nein ∧
    (externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false⟩ false .offen).map (fun e => e.rechtzeitig (⟨2026, 3, 9⟩ : Datum).toTag) = some .ja ∧
    externeBestaetigungEnde ⟨⟨2026, 3, 2⟩, false⟩ true .nein = none := by decide +kernel

/-! ## Voraussetzungen des Schutzes -/

/-- § 4 Abs 1 mit § 2 Z 4 und § 3 Abs 6: Ist die Person bei einer Meldung schutzberechtigt? Nötig sind Informationen aus dem beruflichen Zusammenhang (`beruflich`) und zum
    Zeitpunkt der Meldung hinreichender Grund zur Annahme, dass sie wahr sind (`wahrAnzunehmen`) und Verstöße im Geltungsbereich des Gesetzes
    betreffen (`geltungAnzunehmen`). Anonyme Meldende sind es nur, wenn ihre Identität ohne ihr Zutun bekannt wird (§ 3 Abs 6). Offenlegungen haben weitere Voraussetzungen und sind hier nicht gemeint.
    @key 20001699/p4/abs1
    @key 20001699/p3/abs6 -/
def schutzberechtigt (beruflich wahrAnzunehmen geltungAnzunehmen : Wertung) (anonym identitaetBekannt : Bool) : Wertung :=
  if anonym && !identitaetBekannt then .nein
  else Wertung.und beruflich (Wertung.und wahrAnzunehmen geltungAnzunehmen)

/-- Alle drei Voraussetzungen tragen den Schutz, jede fehlende verneint ihn; anonym gilt das erst, wenn die Identität ohne eigenes Zutun bekannt
    wird. -/
theorem stmk_schutz :
    schutzberechtigt .ja .ja .ja false false = .ja ∧
    schutzberechtigt .nein .ja .ja false false = .nein ∧
    schutzberechtigt .ja .nein .ja false false = .nein ∧
    schutzberechtigt .ja .ja .nein false false = .nein ∧
    schutzberechtigt .ja .offen .ja false false = .offen ∧
    schutzberechtigt .ja .ja .ja true false = .nein ∧
    schutzberechtigt .nein .ja .ja true false = .nein ∧
    schutzberechtigt .ja .ja .ja true true = .ja ∧
    schutzberechtigt .ja .nein .ja true true = .nein := by decide +kernel

/-! ## Benachteiligung (§ 20) und Aufbewahrung (§ 21 Abs 9) -/

/-- Die Fassung 2026 (§ 27 Abs 2) gilt ab dem 27. Februar 2026. Für eine Kenntnis davor ist die frühere Fassung nicht gelesen: `offen`. -/
def fassungStichtag : Datum := ⟨2026, 2, 27⟩

/-- § 20 Abs 1: Die Unwirksamkeit einer Maßnahme ist spätestens binnen drei Monaten ab Kenntnis geltend zu machen (Dienstverfahrensrecht).
    Der Tag der Kenntnis zählt nicht mit (Lesart). Gilt nur für Landes-, Gemeinde- und Gemeindeverbandsbedienstete; für andere Hinweisgeber
    gelten nach Abs 5 nur Abs 2 und 3. Nur für solche Bedienstete aufrufen.
    @key 20001699/p20/abs1 -/
def unwirksamkeitRechtzeitig (kenntnis tag : Datum) : Wertung :=
  if !(zaehlbar kenntnis && zaehlbar tag) || kenntnis.toTag < fassungStichtag.toTag then .offen
  else (fristEnde (kenntnis.plusMonate 3)).rechtzeitig tag.toTag

/-- § 20 Abs 2: Ersatz des Vermögensschadens oder Entschädigung binnen sechs Monaten ab Kenntnis, ‚anstelle des Anspruchs nach Abs 1‘: eine Alternative zu Abs 1, kein zweiter Anspruch neben ihm. Nach Abs 5 gilt das auch für sonstige Hinweisgeber, die zulässigerweise einen Verstoß in einer Angelegenheit der Gesetzgebung des Landes melden
    (diese beiden Bedingungen setzt die Funktion voraus).
    @key 20001699/p20/abs2
    @key 20001699/p20/abs5 -/
def schadenersatzRechtzeitig (kenntnis tag : Datum) : Wertung :=
  if !(zaehlbar kenntnis && zaehlbar tag) || kenntnis.toTag < fassungStichtag.toTag then .offen
  else (fristEnde (kenntnis.plusMonate 6)).rechtzeitig tag.toTag

/-- Beispiel: Kenntnis am 2. März 2026. Die Unwirksamkeit ist bis 2. Juni 2026 geltend zu machen, der Schadenersatz bis 2. September 2026.
    Eine Kenntnis vor 27. Februar 2026 ist `offen`. -/
theorem stmk_anspruch_beispiel :
    unwirksamkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧
    unwirksamkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein ∧
    schadenersatzRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja ∧
    schadenersatzRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .nein ∧
    unwirksamkeitRechtzeitig ⟨2025, 6, 1⟩ ⟨2025, 7, 1⟩ = .offen := by decide +kernel

/-- § 20 Abs 7 (seit 27. Februar 2026) mit § 3 Abs 5: Hinweisgeber verletzen keine Geheimhaltungspflicht, wenn sie hinreichenden Grund zur
    Annahme haben, dass die Meldung notwendig war (`notwendig`). § 3 Abs 5 lässt aber unberührt: den Schutz von Verschlusssachen, die anwaltliche
    und notarielle Verschwiegenheit, die Verschwiegenheit der Gesundheitsberufe, das richterliche Beratungsergebnis und die StPO (`ausgenommen`).
    Sie steht im Abschnitt über den Schutz und setzt die Schutzberechtigung nach § 4 voraus (`berechtigt`, siehe `schutzberechtigt`): damit auch,
    dass hinreichender Grund zur Annahme besteht, der Verstoß falle in den Geltungsbereich (Unionsrecht, § 1 Abs 2 und § 3 Abs 1 bis 3). Andere
    Gesetze sind damit nicht geprüft. `ja`: keine Verletzung; `nein`: die Befreiung dieses Gesetzes greift
    nicht; vor dem Stichtag `offen`.
    @key 20001699/p20/abs7 -/
def geheimhaltungsfreiheit (tat : Datum) (berechtigt notwendig ausgenommen : Wertung) : Wertung :=
  if !(zaehlbar tat) || tat.toTag < fassungStichtag.toTag then .offen
  else Wertung.und berechtigt (Wertung.und (Wertung.nicht ausgenommen) notwendig)

/-- Eine Ärztin, deren Meldung der Verschwiegenheit der Gesundheitsberufe unterliegt, ist nicht befreit, auch wenn die Meldung notwendig schien. -/
theorem stmk_geheimhaltung_ausnahme :
    geheimhaltungsfreiheit ⟨2026, 3, 1⟩ .ja .ja .nein = .ja ∧
    geheimhaltungsfreiheit ⟨2026, 3, 1⟩ .ja .ja .ja = .nein ∧
    geheimhaltungsfreiheit ⟨2026, 3, 1⟩ .ja .ja .offen = .offen ∧
    geheimhaltungsfreiheit ⟨2026, 3, 1⟩ .ja .nein .nein = .nein ∧
    geheimhaltungsfreiheit ⟨2026, 3, 1⟩ .nein .ja .nein = .nein ∧
    geheimhaltungsfreiheit ⟨2026, 3, 1⟩ .offen .ja .nein = .offen ∧
    geheimhaltungsfreiheit ⟨2026, 2, 26⟩ .ja .ja .nein = .offen ∧
    geheimhaltungsfreiheit ⟨2026, 2, 27⟩ .ja .ja .nein = .ja := by decide +kernel

/-- § 21 Abs 9: Personenbezogene Daten sind ab der letztmaligen Verarbeitung dreißig Jahre und darüber hinaus so lange aufzubewahren, als es
    erforderlich und verhältnismäßig ist. Bis einschließlich zum dreißigsten Jahrestag ist Löschen unzulässig (Lesart). Danach gilt die Erforderlichkeit (Wertung):
    Ergebnis `ja`: Die Erforderlichkeit ist weggefallen, die Daten sind zu löschen; `nein`: weiter aufzubewahren.
    @key 20001699/p21/abs9 -/
def loeschenZulaessig (letzteVerarbeitung tag : Datum) (erforderlich : Wertung) : Wertung :=
  if !(zaehlbar letzteVerarbeitung && zaehlbar tag) then .offen
    else if tag.toTag ≤ (letzteVerarbeitung.plusJahre 30).toTag then .nein
  else match erforderlich with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- Beispiel: Letzte Verarbeitung am 2. März 2026. Bis einschließlich 2. März 2056 ist Löschen nicht zulässig (Lesart: der dreißigste Jahrestag
    gehört noch zur Frist, wie ein Fristende). Danach ist Löschen zulässig, wenn die Erforderlichkeit entfallen ist. -/
theorem stmk_loeschen_beispiel :
    loeschenZulaessig ⟨2026, 3, 2⟩ ⟨2056, 3, 1⟩ .nein = .nein ∧
    loeschenZulaessig ⟨2026, 3, 2⟩ ⟨2056, 3, 2⟩ .nein = .nein ∧
    loeschenZulaessig ⟨2026, 3, 2⟩ ⟨2056, 3, 3⟩ .nein = .ja ∧
    loeschenZulaessig ⟨2026, 3, 2⟩ ⟨2056, 3, 3⟩ .ja = .nein ∧
    loeschenZulaessig ⟨2026, 3, 2⟩ ⟨2056, 3, 3⟩ .offen = .offen := by decide +kernel

/-- § 21 Abs 9 (erster der beiden Absätze mit dieser Nummer): Soweit es zum Schutz der Identität der hinweisgebenden Personen
    (`identitaetsschutz`) oder zum Zweck der Folgemaßnahmen (`folgemassnahmen`) erforderlich ist, finden diese Rechte der betroffenen Personen keine
    Anwendung: Information, Auskunft, Berichtigung, Löschung, Einschränkung der Verarbeitung, Widerspruch und Benachrichtigung von einer
    Datenschutzverletzung (Z 1 bis 7). `ja` heißt: im erforderlichen Umfang ausgeschlossen; `nein`: aus diesem Absatz nicht.
    @key 20001699/p21/abs9/satz1
    @key 20001699/p21/abs9/z1
    @key 20001699/p21/abs9/z2
    @key 20001699/p21/abs9/z3
    @key 20001699/p21/abs9/z4
    @key 20001699/p21/abs9/z5
    @key 20001699/p21/abs9/z6
    @key 20001699/p21/abs9/z7 -/
def betroffenenrechteAusgeschlossen (identitaetsschutz folgemassnahmen : Wertung) : Wertung :=
  Wertung.oder identitaetsschutz folgemassnahmen

/-- Schon einer der beiden Zwecke genügt; ohne beide gilt der Ausschluss nicht. -/
theorem stmk_betroffenenrechte :
    betroffenenrechteAusgeschlossen .ja .nein = .ja ∧ betroffenenrechteAusgeschlossen .nein .ja = .ja ∧
    betroffenenrechteAusgeschlossen .nein .nein = .nein ∧ betroffenenrechteAusgeschlossen .offen .nein = .offen := by decide

/-! ## Strafen (§ 25 Abs 2) -/

/-- § 25 Abs 2: Geldstrafe bis zu 5 000 Euro; im Wiederholungsfall ‚mit 10 000 Euro‘ (Lesart: auch dies als Höchstbetrag, wie im ersten Satz). In Cent.
    @key 20001699/p25/abs2 -/
def hoechststrafeCent (wiederholt : Bool) : Nat :=
  if wiederholt then 1000000 else 500000

/-- Ausgewiesen (entfaltet nur die Definition): Die Wiederholung verdoppelt die Höchststrafe. -/
theorem stmk_strafe_doppelt :
    hoechststrafeCent false = 500000 ∧
    hoechststrafeCent true = 2 * hoechststrafeCent false := by decide

end AustrianLawLean.StmkHSchG.Hinweisgeber
