import AustrianLawLean.Grundlagen.Pflichtschablone
import AustrianLawLean.ABGB.Verzug
import AustrianLawLean.KSchG.RuecktrittAblauf

/-!
# Fragen: Pflichten mit Frist und der Diagramm-Export

Beispielfragen an die Module von AP 200 (`Grundlagen/Pflichtschablone.lean`, `ABGB/Verzug.lean`, `KSchG/RuecktrittAblauf.lean`).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Pflichten

open Grundlagen Grundlagen.Wertung Grundlagen.Pflichtschablone

/-! ## Die Schablone: Frist, Grenzen, Folgen -/

/-- **Frage:** Ich soll binnen eines Monats ab dem 31. Jänner 2028 zahlen. Ich überweise am 29. Februar 2028. Bin ich rechtzeitig?
    **Antwort:** Ja. Eine Frist von einem Monat, die am 31. Jänner beginnt, endet am 29. Februar 2028 (2028 ist ein Schaltjahr), weil es im letzten Monat keinen 31. gibt
    (`Datum.plusMonate`, der Grundlagen); der letzte Tag der Frist zählt noch. Am 1. März 2028 wäre es zu spät, im Modell aber nur dann „verletzt“, wenn auch
    feststeht, dass kein Hinderungsgrund vorlag (siehe die nächste Frage). Das Beispiel ist so gewählt, dass das Fristende ein Dienstag ist: Fällt der letzte Tag auf
    einen Sonntag oder Feiertag, tritt nach § 903 ABGB (vorbehaltlich anderer Vereinbarung) der nächste Werktag an seine Stelle; das rechnet das Modell nicht. -/
theorem frage_monatsfrist_letzter_tag :
    (Pflicht.monatsfrist "Schuldner" "Zahlung" ⟨2028, 1, 31⟩ 1).ende = ⟨2028, 2, 29⟩ ∧
    (Pflicht.monatsfrist "Schuldner" "Zahlung" ⟨2028, 1, 31⟩ 1).zustand [⟨⟨2028, 2, 29⟩, .handlung "Zahlung"⟩] ⟨2028, 2, 29⟩ = .ja ∧
    (Pflicht.monatsfrist "Schuldner" "Zahlung" ⟨2028, 1, 31⟩ 1).rechtzeitig ⟨2028, 3, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Die Frist ist am 29. Februar 2028 abgelaufen, bezahlt wurde nichts. Steht damit fest, dass die Pflicht verletzt ist?
    **Antwort:** Offen. Das Modell nimmt einen Hinderungsgrund (Hemmung, Verlängerung, Unmöglichkeit ohne Verschulden) nicht an und schließt ihn nicht aus: Ohne
    Angabe dazu bleibt der Zustand nach Fristablauf offen, nie „verletzt“. Erst wenn der Aufrufer „kein Hinderungsgrund“ einsetzt (`hinderung := nein`), ist die Pflicht
    verletzt; mit „Hinderungsgrund ja“ bleibt sie offen. -/
theorem frage_fristablauf_ohne_hinderungsangabe :
    (Pflicht.monatsfrist "Schuldner" "Zahlung" ⟨2028, 1, 31⟩ 1).zustand [] ⟨2028, 3, 1⟩ = .offen ∧
    ({ Pflicht.monatsfrist "Schuldner" "Zahlung" ⟨2028, 1, 31⟩ 1 with hinderung := .nein } : Pflicht String String).zustand [] ⟨2028, 3, 1⟩ = .nein ∧
    ({ Pflicht.monatsfrist "Schuldner" "Zahlung" ⟨2028, 1, 31⟩ 1 with hinderung := .ja } : Pflicht String String).zustand [] ⟨2028, 3, 1⟩ = .offen := by
  decide +kernel

/-- **Frage:** Die Frist lief bis zum 31. März 2027. Ich zahle erst am 15. April 2027. Wird die Pflicht dadurch nachträglich rechtzeitig erfüllt?
    **Antwort:** Nein. Eine verspätete Handlung macht die Pflicht nicht rückwirkend rechtzeitig: Ist sie am 1. April verletzt (kein Hinderungsgrund), bleibt sie es auch
    am 30. April, nachdem die verspätete Zahlung eingegangen ist (`Pflicht.verletzt_bleibt`). Was die verspätete Zahlung rechtlich bewirkt, entscheidet das Modul der
    jeweiligen Rechtsgrundlage (§ 918 ABGB: sie wirkt nur, wenn sie in einer gesetzten Nachfrist erfolgt). -/
theorem frage_verspaetet_bleibt_verletzt :
    ({ beispiel with hinderung := .nein } : Pflicht String String).zustand [] ⟨2027, 4, 1⟩ = .nein ∧
    ({ beispiel with hinderung := .nein } : Pflicht String String).zustand [⟨⟨2027, 4, 15⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 30⟩ = .nein := by
  decide +kernel

/-! ## § 918 ABGB: Nachfrist und Rücktritt -/

open ABGB.Verzug in
/-- **Frage:** Die Leistung war bis zum 31. März 2027 fällig und wurde nicht erbracht; der Gläubiger setzt am 6. April 2027 eine angemessene Nachfrist bis zum
    20. April und droht den Rücktritt an (entgeltlicher Vertrag). Der Schuldner leistet am 20. April. Liegen am 21. April die Voraussetzungen des Rücktritts nach
    § 918 Abs 1 ABGB vor?
    **Antwort:** Nein. Er hat in der Nachfrist geleistet; im Modell sind dann die Voraussetzungen nicht erfüllt (`nachholung_in_nachfrist_vermeidet_ruecktritt`). Leistet er
    erst am 21. April, ist die Nachfrist fruchtlos abgelaufen und die Voraussetzungen sind erfüllt (im Modell): Eine zu späte Leistung heilt nicht. Ob die Nachfrist
    „angemessen“ war und ob der Rücktritt angedroht wurde, sind in diesem Beispiel angenommene Wertungen; ebenso, dass er die Erfüllung nicht verweigert hat und
    die Nachholung nicht aussichtslos war und der Gläubiger selbst vertragstreu ist (bei Verweigerung oder Aussichtslosigkeit entfiele nach der Rechtsprechung die Nachfrist, `ABGB.Verzug.ruecktritt_bei_verweigerung`). Die Nachfrist wurde nach dem Ende der Leistungszeit gesetzt; eine
    früher gesetzte zählt im Modell nicht (Ergebnis `offen`, `vorzeitige_nachfrist_nie_ja`). -/
theorem frage_nachholung_in_nachfrist :
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis, ⟨⟨2027, 4, 20⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .nein ∧
    beispiel.ruecktrittsvoraussetzungen [nachfristEreignis, ⟨⟨2027, 4, 21⟩, .handlung .erfuellung⟩] ⟨2027, 4, 21⟩ = .ja := by
  decide +kernel

/-! ## § 3 KSchG: Rücktrittsfrist als Pflicht -/

open KSchG.RuecktrittAblauf in
/-- **Frage:** Ich habe am 10. März 2027 an der Haustür einen Vertrag über 800 Euro geschlossen und keine Urkunde mit der Belehrung bekommen. Ich schicke meine
    Rücktrittserklärung am 24. März 2028 ab. Habe ich rechtzeitig zurückgetreten?
    **Antwort:** Ja. Ohne Urkunde läuft die Frist zwölf Monate und 14 Tage und endet am 24. März 2028; die Absendung am letzten Tag genügt (§ 3 Abs 4 KSchG). Am 25. März 2028
    wäre die Frist versäumt, im Modell aber nur dann „nein“, wenn feststeht, dass kein Hinderungsgrund vorlag; sonst bleibt es offen. Das Ergebnis gilt für die
    Lesart „zuerst die Monate, dann die Tage“ (siehe `KSchG.Ruecktritt`). -/
theorem frage_haustuer_ohne_urkunde :
    (ruecktrittsfrist vertrag none).ende = ⟨2028, 3, 24⟩ ∧
    ausgeuebt KSchG.Ruecktritt.haustuer vertrag none [⟨⟨2028, 3, 24⟩, .handlung .ruecktrittAbsenden⟩] ⟨2028, 3, 24⟩ = .ja ∧
    ausgeuebt KSchG.Ruecktritt.haustuer vertrag none [⟨⟨2028, 3, 25⟩, .handlung .ruecktrittAbsenden⟩] ⟨2028, 3, 25⟩ = .offen := by
  decide +kernel

/-! ## § 918 ABGB: Verweigerung der Erfüllung -/

open ABGB.Verzug in
/-- **Frage:** Der Handwerker soll bis zum 31. März 2027 liefern. Schon am 10. März erklärt er ernsthaft und endgültig, er werde nicht liefern. Muss ich
    den Termin abwarten und eine Nachfrist setzen, bevor die Voraussetzungen des Rücktritts nach § 918 ABGB erfüllt sind?
    **Antwort:** Nein. Nach der Rechtsprechung des OGH (RS0018416, RS0024465) kann bei ernsthafter Verweigerung auch schon vor Fälligkeit ohne Nachfrist
    zurückgetreten werden; der Wortlaut des § 918 Abs 1 ABGB nennt diese Ausnahme nicht. Angenommen sind ein entgeltlicher Vertrag, dass ich selbst
    vertragstreu bin, dass noch nichts geliefert ist, und dass die Weigerung wirklich ernsthaft und endgültig ist (eine Wertung des Einzelfalls; steht sie nicht fest, ist das Ergebnis offen).
    Der Rücktritt selbst muss noch erklärt werden; das rechnet das Modell nicht. -/
theorem frage_verweigerung_vor_faelligkeit :
    ({ ABGB.Verzug.beispiel with erfuellungVerweigert := .ja } : Lage).ruecktrittsvoraussetzungen [] ⟨2027, 3, 10⟩ = .ja ∧
    ({ ABGB.Verzug.beispiel with erfuellungVerweigert := .offen } : Lage).ruecktrittsvoraussetzungen [] ⟨2027, 3, 10⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Pflichten
