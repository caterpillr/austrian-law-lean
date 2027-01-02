import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Elektrizitätsrecht der Länder: Erlöschen einer Genehmigung nach Fristen in Jahren

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Baustein für die Erlöschensregeln der Landes-Elektrizitätswirtschaftsgesetze von Kärnten (K-ElWOG 2011, § 15 Abs 1
lit a, b, c und e), Oberösterreich (Oö. ElWOG 2006, § 16 Abs 1 Z 1 bis 3) und Steiermark (StmkElWOG 2005, § 17 Abs 1 Z 1 und 2).
Alle drei Regeln haben denselben Bau: Eine Frist in vollen Jahren läuft ab einem Bezugstag (Rechtskraft, Fertigstellung,
Vorliegen der Voraussetzungen, Beginn der Unterbrechung). Ist die Handlung bis zum Fristende nicht erledigt, erlischt die
Genehmigung nach dem Fristende.

**Annahmen (der Text sagt dazu nichts):**
* Die Frist in Jahren endet am Jahrestag des Bezugstages (`Datum.plusJahre`); ab dem folgenden Tag erlischt die Genehmigung.
  Am Jahrestag selbst ist sie noch nicht erloschen.
* Fällt das rechnerische Ende auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, wird es nach
  § 33 Abs 2 AVG auf den nächsten Werktag verschoben (`Fristende.fristendeAvg33`). Ob dieser Rahmen für das Landesrecht gilt,
  sagt der Text nicht. Das Modell nimmt ihn an und weist den Zeitraum zwischen rechnerischem und verschobenem Ende als
  `offen` aus, denn die andere Lesart (keine Verschiebung) führt dort zu einem anderen Ergebnis.
* Die Eingabe `verlaengert` steht für eine Entscheidung, die das Fristende verschiebt: eine bewilligte Verlängerung oder die
  Abweisung eines Antrags, der die Frist bis dahin gehemmt hat. Das neue Ende kennt das Modell nicht: `offen`. Ein noch
  anhängiger Antrag auf Verlängerung hemmt die Frist; der Aufrufer gibt ihn bei `erledigt` als `ja` ein. Kärnten (§ 15 Abs 2: „darf … erstrecken“) nennt keinen Antrag vor Fristablauf; Oberösterreich
  (§ 16 Abs 2) und Steiermark (§ 17 Abs 2) sagen „hat … zu verlängern“ bei einem Antrag vor Fristablauf.
* **Frühjahr 2020.** Ob die Zeit vom 22. März bis 30. April 2020 auch hier nicht zählt (§ 2 Abs 1 COVID-19-VwBG nennt die Zeit für einen
  verfahrenseinleitenden Antrag, etwa auf Verlängerung), ist nicht entschieden. Berührt die Frist diesen Zeitraum, ist das Erlöschen bis
  zum entsprechend späteren Ende `offen`, danach `ja`. Eine Handlung oder ein Antrag zwischen dem rechnerischen und diesem späteren Ende ist
  als `offen` einzugeben.

## Geltungsbeginn

Der Baustein hat keinen eigenen Zeitbezug; die Fassungen der Gesetze stehen in den Modulen der Länder. Wo eine ältere Fassung nicht
gelesen oder anders ist, gibt `nurAb` `offen` aus.

## Befunde

* Ein `nein` heißt: die Genehmigung erlischt (noch) nicht. Vor dem rechnerischen Ende ist das immer `nein`, auch wenn die
  Handlung noch nicht erledigt ist, denn die Frist läuft noch.
* In der Zone zwischen rechnerischem und verschobenem Ende ist das Ergebnis bei nicht erledigter Handlung `offen`, nie `ja`.

## Nicht modelliert

* Die Unterbrechung nach § 17 Abs 1 Z 2 des Steiermärkischen Gesetzes und § 15 Abs 1 lit e des Kärntner Gesetzes ist als
  Bezugstag des Beginns der Unterbrechung eingegeben; ob eine Unterbrechung `sachlich gerechtfertigt` ist, entscheidet der
  Aufrufer (`Wertung`).
-/

namespace AustrianLawLean.Elektrizitaet.Erloeschen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (beruehrt2020 spaetestesEnde verlaengertAntrag)

/-- Erlöschen nach einer Frist in vollen Jahren ab `beginn`. `erledigt` heißt: die Handlung ist bis zum rechnerischen Ende
    erledigt (ja, nein, offen). Wurde erst zwischen dem rechnerischen und dem spätesten möglichen Ende (verschoben auf den Werktag,
    verlängert um das Frühjahr 2020) gehandelt oder der Antrag gestellt, ist `offen` einzugeben, denn ob das spätere Ende gilt, ist offen. Ein anhängiger, rechtzeitig gestellter
    Verlängerungsantrag zählt als erledigt, weil er die Frist hemmt. `verlaengert` heißt: das Fristende ist durch eine
    Entscheidung verschoben (bewilligte Verlängerung oder Abweisung nach Hemmung; ja, nein, offen). Ergebnis `ja` heißt: die Genehmigung ist nach dieser Regel erloschen. -/
def erloschenNachFrist (beginn : Datum) (jahre : Nat) (stichtag : Datum) (erledigt verlaengert : Wertung) : Wertung :=
  let rechnerisch := beginn.plusJahre jahre
  let ende := AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 rechnerisch
  if Datum.le stichtag rechnerisch then nein
  else if Datum.le stichtag ende then
    (match erledigt with
     | ja => nein
     | _ => offen)
  else
    (match erledigt with
     | ja => nein
     | offen => offen
     | nein =>
       (match verlaengert with
        | nein =>
          if beruehrt2020 beginn ende
              && Datum.le stichtag (spaetestesEnde (verlaengertAntrag beginn rechnerisch)) then offen else ja
        | _ => offen))

/-- Beispiel: Bezugstag Mittwoch 10. Jänner 2024, drei Jahre: das rechnerische Ende ist Sonntag 10. Jänner 2027, verschoben wird
    auf Montag 11. Jänner 2027. Am rechnerischen Ende ist nichts erloschen, am verschobenen Ende noch nicht, danach schon. -/
example : erloschenNachFrist ⟨2024, 1, 10⟩ 3 ⟨2027, 1, 10⟩ nein nein = nein := by decide

example : erloschenNachFrist ⟨2024, 1, 10⟩ 3 ⟨2027, 1, 11⟩ nein nein = offen := by decide

example : erloschenNachFrist ⟨2024, 1, 10⟩ 3 ⟨2027, 1, 12⟩ nein nein = ja := by decide

/-- Beispiel: Baubeginn erst am verschobenen Ende (Montag 11. Jänner 2027) wird als `offen` eingegeben; auch am 12. Jänner bleibt es offen.
    Bei Baubeginn bis zum rechnerischen Ende ist nichts erloschen. -/
example : erloschenNachFrist ⟨2024, 1, 10⟩ 3 ⟨2027, 1, 12⟩ offen nein = offen := by decide

example : erloschenNachFrist ⟨2024, 1, 10⟩ 3 ⟨2027, 1, 12⟩ ja nein = nein := by decide

/-- Beispiel: erledigt ist die Handlung nicht, die Frist ist abgelaufen, eine Verlängerung ist nicht bewilligt: erloschen. Mit
    bewilligter Verlängerung ist es offen, weil das neue Ende nicht bekannt ist. -/
example : erloschenNachFrist ⟨2020, 5, 20⟩ 5 ⟨2025, 5, 21⟩ nein nein = ja := by decide

example : erloschenNachFrist ⟨2020, 5, 20⟩ 5 ⟨2025, 5, 21⟩ nein ja = offen := by decide

/-- Beispiel: die Handlung ist erledigt; dann erlischt nichts, auch nicht nach dem Fristende. -/
example : erloschenNachFrist ⟨2020, 5, 20⟩ 5 ⟨2025, 5, 21⟩ ja nein = nein := by decide

/-- Beispiel Frühjahr 2020: Die Frist von fünf Jahren endet rechnerisch am Dienstag, 14. April 2020, mitten im ausgenommenen Zeitraum.
    Am 4. Mai 2020 ist das Erlöschen `offen`, ein Jahr später steht es fest. -/
example : erloschenNachFrist ⟨2015, 4, 14⟩ 5 ⟨2020, 5, 4⟩ nein nein = offen ∧
    erloschenNachFrist ⟨2015, 4, 14⟩ 5 ⟨2021, 5, 4⟩ nein nein = ja := by decide +kernel

/-- Rechnerisches Ende am Samstag, 21. März 2020, verschoben auf Montag, 23. März, in den ausgenommenen Zeitraum: am 24. März `offen`. -/
example : erloschenNachFrist ⟨2015, 3, 21⟩ 5 ⟨2020, 3, 24⟩ nein nein = offen := by decide +kernel

/-- Bis zum rechnerischen Ende erlischt nach der Fristregel nichts, gleich was bis dahin geschehen ist. -/
theorem erloschen_nicht_vor_fristende (beginn : Datum) (jahre : Nat) (stichtag : Datum) (erledigt verlaengert : Wertung)
    (h : Datum.le stichtag (beginn.plusJahre jahre) = true) :
    erloschenNachFrist beginn jahre stichtag erledigt verlaengert = nein := by
  unfold erloschenNachFrist
  simp [h]

/-- Schranke für ältere Fassungen: Liegt der maßgebliche Tag (`tag`) vor dem Beginn der gelesenen Fassung (`ab`), steht ein Erlöschen
    nicht fest und auch nicht das Gegenteil, weil damals eine andere Regel gelten konnte: `offen`. -/
def nurAb (ab tag : Datum) (x : Wertung) : Wertung :=
  if Datum.lt tag ab then offen else x

example : nurAb ⟨2018, 6, 23⟩ ⟨2018, 6, 22⟩ ja = offen ∧ nurAb ⟨2018, 6, 23⟩ ⟨2018, 6, 23⟩ ja = ja ∧
    nurAb ⟨2018, 6, 23⟩ ⟨2018, 6, 22⟩ nein = offen := by decide

/-- Eine Fristregel, die an ein Ereignis anknüpft: Ist das Ereignis nicht eingetreten (`none`), hat die Frist nicht begonnen und die
    Genehmigung ist nach dieser Regel nicht erloschen. -/
def seitEreignis (ereignis : Option Datum) (regel : Datum → Wertung) : Wertung :=
  match ereignis with
  | none => nein
  | some d => regel d

end AustrianLawLean.Elektrizitaet.Erloeschen
