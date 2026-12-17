import AustrianLawLean.WrLBG.Urne
import AustrianLawLean.WrLBG.Totenbeschau

/-!
# Fall: Der Todesfall in der Mietwohnung (fiktiver Fall)

## Sachverhalt

Eine Wienerin stirbt am Freitag, 18. Dezember 2026, in der Mietwohnung, die sie mit ihrem Lebensgefährten bewohnt hat.
Ihr Sohn und ihre Tochter leben in Salzburg und wissen vom Todesfall. Der Arzt stellt noch am 18. Dezember die
Todesbescheinigung aus. In einer schriftlichen letztwilligen Verfügung hat die Verstorbene die Feuerbestattung
gewünscht und festgelegt, dass die Urne bei ihrem Lebensgefährten in der Wohnung bleiben darf. Der Sohn möchte eine
Erdbestattung. Ein Bestattungsunternehmen hat den Kindern (als der Familie) die Anzeige des Todesfalls zugesagt. Der Lebensgefährte fragt,
wer anzeigen und die Bestattung veranlassen muss, bis wann das geschehen muss, wer die Bestattungsart bestimmt und ob
er die Urne in der Mietwohnung behalten darf. Die Hausverwaltung hat dem schriftlich noch nicht zugestimmt. Der Sohn ist mit der Urne in der Wohnung nicht einverstanden.

## Was der Fall zeigt

* **Anzeige:** Die Familie (Sohn und Tochter, im Modell eine Gruppe) geht dem Mitbewohner vor; weil das
  Bestattungsunternehmen der Familie die Anzeige zugesagt hat, geht diese Pflicht auf das Unternehmen über, und der
  Lebensgefährte als Mitbewohner ist nicht verpflichtet (`anzeige`, § 2 Abs 2, 3 und 5).
* **Frist:** Fünf Tage ab Ausstellung enden rechnerisch am Mittwoch, 23. Dezember 2026, einem Werktag; ab Donnerstag,
  24. Dezember, müsste der Magistrat bestatten, wenn niemand die Bestattung veranlasst hätte (`frist`, § 19 Abs 6; der
  24. Dezember ist kein gesetzlicher Feiertag).
* **Nahe Angehörige:** Kinder sind es, der Lebensgefährte nicht (`angehoerige`, § 19 Abs 5).
* **Bestattungsart:** Der Wunsch der Verstorbenen geht dem des Sohnes vor (`art`, § 28 Abs 2).
* **Urne in der Wohnung:** Ohne die schriftliche Zustimmung der Eigentümer (Hausverwaltung für die Liegenschaft) ist
  der Antrag nicht bewilligungsfähig; mit ihr, unter den angenommenen Wertungen (kein Verstoß gegen Anstand, kein Urnenhain)
  schon (`urne`, § 25a Abs 1). Ausgefolgt wird die Urne dem Lebensgefährten als Privatperson nur mit Bewilligung (`ausfolgung`, § 30 Abs 7).

## Verwendete Normen

RIS, Fassung vom 13. Dezember 2026, CC BY 4.0. Wiener Leichen- und Bestattungsgesetz § 2 (`LWI40005112`), § 19
(`LWI40016401`), § 25a (`LWI40016404`), § 28 (`LWI40012877`), § 30 (`LWI40016406`); der Wortlaut steht in
`WrLBG/Totenbeschau.lean`, `WrLBG/Bestattung.lean`, `WrLBG/Urne.lean`.

## Nicht modelliert

* Wer „Familienangehörige“ und „Mitbewohner“ im Einzelfall ist, die Kosten der Bestattung, die Genehmigung des Magistrats im
  Einzelnen (zwei Wochen, Auflagen), die Beurkundung des Sterbefalls nach dem Personenstandsrecht.
* Ob die Anzeigepflicht jede einzelne Familienangehörige trifft oder die Gruppe (das Modell kennt nur die Gruppe) und ob „vorhanden“
  Kenntnis voraussetzt (Lesart, siehe `WrLBG/Totenbeschau.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall: Der Todesfall in der Mietwohnung (fiktiv), Wiener Leichen- und Bestattungsgesetz §§ 2, 19, 25a, 28, 30 | `anzeige`, `frist`, `art`, `urne`, `ausfolgung`

namespace AustrianLawLean.Faelle.Bestattung

open AustrianLawLean.WrLBG
open AustrianLawLean.WrLBG.Totenbeschau (Todesfall Stelle Gruppe)
open AustrianLawLean.Grundlagen

/-- § 2 Abs 2, 3 und 5: Der Todesfall in der Wohnung: Familie (Sohn, Tochter) und Mitbewohner (Lebensgefährte) sind da; das
    Bestattungsunternehmen hat der Familie die Anzeige zugesagt: Die Pflicht der Gruppe „Familie“ geht auf das Unternehmen
    über, der Lebensgefährte als Mitbewohner ist nicht verpflichtet. -/
theorem anzeige :
    Totenbeschau.pflichtige ⟨false, ⟨true, true, false, false, false⟩, false, some (.gruppe .familie)⟩ =
      [.bestattungsunternehmen] := by decide

/-- § 19 Abs 6: Ausgestellt am Freitag, 18. Dezember 2026; rechnerisches Ende Mittwoch, 23. Dezember (Werktag, kein
    Verschieben); am 23. Dezember muss der Magistrat noch nicht, am 24. Dezember schon bestatten, wenn niemand
    veranlasst hat. -/
theorem frist :
    Bestattung.fristEnde (Bestattung.kalender 2026) false ⟨2026, 12, 18⟩ = AVG.Fristen.Datum.toTag ⟨2026, 12, 23⟩ ∧
    Bestattung.magistratMussVeranlassen (Bestattung.kalender 2026) false ⟨2026, 12, 18⟩ ⟨2026, 12, 23⟩ false = false ∧
    Bestattung.magistratMussVeranlassen (Bestattung.kalender 2026) false ⟨2026, 12, 18⟩ ⟨2026, 12, 24⟩ false = true := by
  decide

/-- § 19 Abs 5: Die Kinder sind nahe Angehörige, der Lebensgefährte nicht. -/
theorem angehoerige :
    Bestattung.naherAngehoeriger .kind = true ∧ Bestattung.naherAngehoeriger .lebensgefaehrte = false := by decide

/-- § 28 Abs 2: Die Verstorbene hat die Feuerbestattung verfügt; der Sohn (Auftraggeber) wünscht die Erdbestattung; es
    gilt die Verfügung. -/
theorem art :
    Bestattung.massgeblich ⟨false, false, some .feuerbestattung, .erdbestattung⟩ = .verfuegung .feuerbestattung := by decide

/-- § 25a Abs 1: Der Antrag des Lebensgefährten auf Aufbewahrung der Urne: Zustimmung der Verstorbenen schriftlich
    vorhanden (sie trägt Z 2 allein, obwohl der Sohn nicht zustimmt), Urne plombiert; Anstand und Urnenhain im Fall als nicht gegeben angenommen. Ohne Zustimmung der Eigentümer
    „nein“, mit ihr „ja“. -/
theorem urne :
    Urne.bewilligungsfaehig ⟨false, true, ⟨.nichtVorhanden, .nichtZugestimmt, .nichtVorhanden⟩, .nein, true, .nein⟩ = .nein ∧
    Urne.bewilligungsfaehig ⟨true, true, ⟨.nichtVorhanden, .nichtZugestimmt, .nichtVorhanden⟩, .nein, true, .nein⟩ = .ja := by
  decide

/-- § 30 Abs 7: Der Lebensgefährte als Privatperson ohne Bewilligung bekommt die Urne nicht ausgefolgt, mit Bewilligung
    nach § 25a schon. -/
theorem ausfolgung :
    Urne.urneAbgabeErlaubt .allgemein .ausfolgen .privatpersonOhneBewilligung = false ∧
    Urne.urneAbgabeErlaubt .bestattungsunternehmen .ausfolgen .personMitBewilligung = true := by
  decide

end AustrianLawLean.Faelle.Bestattung
