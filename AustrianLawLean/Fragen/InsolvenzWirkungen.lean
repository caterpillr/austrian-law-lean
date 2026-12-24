import AustrianLawLean.IO.Absonderung
import AustrianLawLean.IO.Aufrechnung
import AustrianLawLean.IO.ForderungenMitverpflichtete
import AustrianLawLean.IO.RechtsstreitVerjaehrung
import AustrianLawLean.IO.WirkungEroeffnung

/-!
# Fragen: Was sich mit der Eröffnung eines Insolvenzverfahrens ändert

Beispielfragen zu §§ 2 bis 20 IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzWirkungen

open _root_.AustrianLawLean.IO
open Grundlagen (Datum)

/-- **Frage:** Ich habe am 13. November 2026 eine Rechnung über 500 Euro an meinen Tischler bezahlt. Am Tag davor war seine Insolvenz in der Ediktsdatei bekannt gemacht worden, das wusste ich nicht. Muss ich noch einmal zahlen?
    **Antwort:** Als Privatperson in der Regel nicht. Seit 13. November, 0 Uhr, hätten Sie zwar an den Insolvenzverwalter zahlen müssen. Sie sind aber frei, wenn Sie nichts wussten und Ihnen kein Vorwurf zu machen ist (§ 3 Abs 2 Insolvenzordnung). Beweisen müssen das Sie. Dass Sie nicht in der Ediktsdatei nachgesehen haben, genügt bei Privatpersonen nicht für einen Vorwurf; anders, wenn es deutliche Hinweise auf die Insolvenz gab. Für Unternehmen kann das strenger sein.
    Wussten Sie davon, zahlen Sie noch einmal, aber nur so viel, wie nicht beim Verwalter angekommen ist. Eine Zahlung am 12. November war noch in Ordnung. Das alles gilt, wenn ein Insolvenzverwalter bestellt ist; verwaltet sich der Betrieb laut Edikt selbst (Eigenverwaltung), gelten andere Regeln. Heben Sie den Zahlungsbeleg auf und melden Sie sich beim Insolvenzverwalter; ob es einen gibt und wer es ist, steht im Edikt. -/
theorem frage_zahlung_an_insolventen :
    let b : Datum := ⟨2026, 11, 12⟩
    let z : WirkungEroeffnung.Zahlung := ⟨⟨2026, 11, 13⟩, 50000, 0, .nein, .nein⟩
    WirkungEroeffnung.befreit b z = some .ja ∧ WirkungEroeffnung.befreit b { z with sorgfaltVerletzt := .ja } = some .nein ∧ WirkungEroeffnung.befreitCent b { z with bekannt := .ja, zugewendet := 20000 } = some 20000 ∧ WirkungEroeffnung.befreit b { z with tag := b } = none := by
  decide

/-- **Frage:** Ich habe meinen Kunden auf 8000 Euro geklagt, jetzt ist er insolvent. Was wird aus meinem Prozess?
    **Antwort:** Er steht still, automatisch und ohne Antrag (§ 7 Abs 1 Insolvenzordnung). Melden Sie die Forderung beim Insolvenzgericht an, und zwar bis zu dem Tag, der im Edikt steht. Nur die Anmeldung unterbricht auch die Verjährung, wenn noch keine Klage läuft.
    Erkennt der Verwalter die Forderung an und bestreitet sie auch kein anderer Gläubiger, brauchen Sie den Prozess nicht mehr. Wird sie bestritten, können Sie ihn nach der Prüfungstagsatzung fortsetzen lassen, vorher nicht (§ 7 Abs 3). Halten Sie dafür die Frist ein, die Ihnen das Gericht nennt. -/
theorem frage_prozess_gegen_insolventen :
    RechtsstreitVerjaehrung.unterbrochen .anmeldeforderung = true ∧ RechtsstreitVerjaehrung.mitSchuldner .anmeldeforderung = .ausgeschlossen ∧ RechtsstreitVerjaehrung.aufnahme .anmeldeforderung ⟨false, false, .offen⟩ .gegner = .ausgeschlossen ∧ RechtsstreitVerjaehrung.aufnahme .anmeldeforderung ⟨true, false, .ja⟩ .gegner = .besteht := by
  decide

/-- **Frage:** Meine Forderung verjährt am 10. März 2027, der Schuldner ist seit Jänner insolvent. Genügt es, das Ende des Verfahrens abzuwarten?
    **Antwort:** Nein. Die Insolvenz allein hält die Verjährung nicht auf. Melden Sie die Forderung spätestens am 10. März 2027 beim Insolvenzgericht an (§ 9 Abs 1 Insolvenzordnung). Dann beginnt die Frist erst nach dem Ende des Verfahrens neu.
    Bestreitet der Verwalter oder ein anderer Gläubiger die Forderung, müssen Sie in der Regel innerhalb der Frist klagen, die das Gericht bestimmt. Haben Sie schon ein vollstreckbares Urteil, muss derjenige klagen, der bestreitet (§ 110 Abs 2). Klagen Sie nicht, ist sie danach verjährt, wenn auch die ursprüngliche Frist schon vorbei ist. -/
theorem frage_verjaehrung_in_der_insolvenz :
    let v := RechtsstreitVerjaehrung.verjaehrung ⟨2027, 3, 10⟩ 3
    v .keine = .endetAm ⟨2027, 3, 10⟩ ∧ v (.unbestritten ⟨2027, 3, 10⟩ none) = .unterbrochen ∧ v (.unbestritten ⟨2027, 3, 11⟩ none) = .endetAm ⟨2027, 3, 10⟩ ∧ v (.bestritten ⟨2027, 3, 1⟩ ⟨2027, 6, 30⟩ .nein) = .endetAm ⟨2027, 6, 30⟩ := by
  decide +kernel

/-- **Frage:** Mein Privatkonkurs wurde am 12. November 2026 bekannt gemacht. Mein Lohn ist gepfändet und außerdem an die Bank abgetreten. Wie lange geht das noch weiter?
    **Antwort:** Die Pfändung endet am 30. November 2026, die Abtretung an die Bank erst am 30. November 2028 (§ 12a Insolvenzordnung). Bei einer Bekanntmachung ab dem 16. des Monats läuft die Pfändung bis zum Ende des nächsten Monats; genau am 15. ist es nicht geklärt. Das Gericht teilt dem Arbeitgeber mit, wann die Rechte enden.
    Beide leben wieder auf, wenn die Entschuldung scheitert, etwa weil Sie den Zahlungsplan nicht erfüllen und die Forderung wieder auflebt oder weil das Abschöpfungsverfahren vorzeitig eingestellt wird. Das Existenzminimum bleibt Ihnen immer; bei Unterhalt ist es niedriger, und eine Pfändung für laufenden Unterhalt geht in diesem Teil weiter. Die staatlich anerkannte Schuldenberatung hilft Ihnen kostenlos. -/
theorem frage_lohnpfaendung_privatkonkurs :
    Absonderung.endePfaendungOderVerwaltung ⟨2026, 11, 12⟩ = some (.am (⟨2026, 11, 30⟩ : Datum).toTag) ∧ Absonderung.endeAbtretung ⟨2026, 11, 12⟩ = some (.am (⟨2028, 11, 30⟩ : Datum).toTag) ∧ Absonderung.endePfaendungOderVerwaltung ⟨2026, 11, 16⟩ = some (.am (⟨2026, 12, 31⟩ : Datum).toTag) ∧
    Absonderung.endePfaendungOderVerwaltung ⟨2026, 11, 15⟩ = some (.offen (⟨2026, 11, 30⟩ : Datum).toTag (⟨2026, 12, 31⟩ : Datum).toTag) ∧ Absonderung.lohnrechtLebtAuf .forderungLebtAuf = .besteht ∧ Absonderung.lohnrechtLebtAuf .abschoepfungEingestellt = .besteht := by
  decide +kernel

/-- **Frage:** Ich habe am 2. November 2026 das Auto meines Schuldners pfänden lassen. Am 12. November wurde seine Insolvenz bekannt gemacht. Bekomme ich das Geld aus dem Verkauf?
    **Antwort:** Nein. Ein Pfandrecht, das Sie in den letzten 60 Tagen vor der Eröffnung durch Exekution erworben haben, erlischt (§ 12 Abs 1 Insolvenzordnung). Der Erlös gehört allen Gläubigern. Melden Sie Ihre Forderung im Insolvenzverfahren an, Sie bekommen dann die Quote.
    Hätten Sie spätestens am 12. September gepfändet, bliebe das Pfandrecht. Auch ein vertraglich vereinbartes Pfand fällt nicht unter diese Regel, es kann aber anfechtbar sein. Wird das Verfahren mangels Vermögens aufgehoben, lebt Ihr Pfandrecht wieder auf, solange das Auto noch nicht verkauft ist. -/
theorem frage_pfaendung_kurz_vor_insolvenz :
    Absonderung.erlischt ⟨2026, 11, 12⟩ ⟨true, false, ⟨2026, 11, 2⟩⟩ = .ja ∧ Absonderung.erlischt ⟨2026, 11, 12⟩ ⟨true, false, ⟨2026, 9, 12⟩⟩ = .nein ∧ Absonderung.erlischt ⟨2026, 11, 12⟩ ⟨false, false, ⟨2026, 11, 2⟩⟩ = .nein ∧ Absonderung.lebtAuf false .aufhebung123a = true := by
  decide

/-- **Frage:** Ich schulde einem Installateur 1000 Euro, er schuldet mir seit dem Sommer 600 Euro aus einer Überzahlung. Jetzt ist er insolvent. Muss ich die 1000 Euro voll zahlen und bekomme für meine 600 nur die Quote?
    **Antwort:** Nein. Bestanden beide Forderungen schon vor der Eröffnung, dürfen Sie aufrechnen und zahlen nur 400 Euro (§ 19 Insolvenzordnung). Teilen Sie das dem Insolvenzverwalter (bei Eigenverwaltung dem Betrieb selbst) schriftlich mit und legen Sie Belege bei. Warten Sie damit nicht: Ist ein Sanierungsplan einmal rechtskräftig bestätigt, können Sie in der Regel nur noch die Quote abziehen.
    Verboten ist es, wenn eine der beiden Forderungen erst nach der Eröffnung dazugekommen ist, oder wenn Sie Ihre Forderung in den letzten sechs Monaten davor erworben haben und schon wussten oder wissen mussten, dass er zahlungsunfähig ist (§ 20). -/
theorem frage_aufrechnen_mit_insolventem :
    let f : Aufrechnung.Fall := ⟨⟨2026, 9, 1⟩, ⟨2026, 7, 15⟩, .nein, none, false, .nein⟩
    Aufrechnung.zulaessig ⟨2026, 11, 12⟩ f = .ja ∧ ABGB.Aufrechnung.aufheben 100000 60000 = ⟨40000, 0⟩ ∧ Aufrechnung.zulaessig ⟨2026, 11, 12⟩ { f with erworben := ⟨2026, 11, 20⟩ } = .nein ∧ Aufrechnung.zulaessig ⟨2026, 11, 12⟩ { f with kenntnisBeiErwerb := .ja } = .nein := by
  decide

/-- **Frage:** Ich habe für einen Kredit meines Bruders gebürgt, 10 000 Euro sind offen. Er ist insolvent, die Bank hat die ganze Forderung angemeldet und verlangt jetzt von mir 6000 Euro. Bekomme ich etwas aus der Insolvenz zurück?
    **Antwort:** Vorerst nicht. Solange die Bank nicht ihr ganzes Geld hat, nimmt sie mit den vollen 10 000 Euro teil, auch wenn Sie zahlen (§ 18 Abs 1 Insolvenzordnung). Bei einer Quote von 20 Prozent bekommt sie 2000 Euro. Neben ihr können Sie dieselbe Forderung nicht noch einmal anmelden (§ 17 Abs 2).
    Meldet die Bank nicht an, sollten Sie es tun. Haben Sie schon vor der Eröffnung etwas gezahlt, melden Sie diesen Betrag selbst an. Zahlen Sie der Bank die ganze restliche Schuld, können Sie an ihre Stelle treten. Bekommt die Bank zusammen mehr, als ihr zusteht, geht der Überschuss an die, die Rückgriff nehmen können, etwa an Sie. -/
theorem frage_buerge_in_der_insolvenz :
    ForderungenMitverpflichtete.teilnahmeCent 1000000 0 600000 = 1000000 ∧ ForderungenMitverpflichtete.auszahlungCent 1000000 0 600000 2000 = 200000 ∧ ForderungenMitverpflichtete.kuenftigerRegress true = .ausgeschlossen ∧ ForderungenMitverpflichtete.kuenftigerRegress false = .besteht ∧ ForderungenMitverpflichtete.ersatzCent 100000 600000 700000 true = 100000 ∧ ForderungenMitverpflichtete.ueberschussCent 1000000 0 900000 2000 = 100000 := by
  decide

/-- **Frage:** Ich gehe in Privatkonkurs und wohne mit meiner Familie zur Miete. Verliere ich die Wohnung?
    **Antwort:** Nicht wegen des Konkurses. Das Mietrecht fällt zwar zuerst in die Insolvenzmasse, das Gericht muss es Ihnen aber zur freien Verfügung überlassen, wenn Sie und Ihre Familie die Räume brauchen (§ 5 Abs 4 Insolvenzordnung). Fragen Sie beim Insolvenzgericht nach dem Beschluss.
    Die laufende Miete müssen Sie weiter zahlen, sonst kann der Vermieter kündigen. Bei einer eigenen Wohnung ist es anders: Sie dürfen unentbehrliche Räume benützen, die Wohnung kann aber trotzdem verkauft werden. Die staatlich anerkannte Schuldenberatung hilft Ihnen kostenlos. -/
theorem frage_mietwohnung_im_privatkonkurs :
    WirkungEroeffnung.mietrechtUeberlassen true .ja = .ja ∧ WirkungEroeffnung.mietrechtUeberlassen true .nein = .nein := by
  decide

/-- **Frage:** Unser Geschäftslokal soll wegen alter Mietschulden geräumt werden. Seit gestern läuft ein Sanierungsverfahren. Lässt sich die Räumung verhindern?
    **Antwort:** Ja, vorerst. Der Insolvenzverwalter (bei Eigenverwaltung klären Sie den Antrag mit dem Sanierungsverwalter) kann beantragen, dass die Räumung aufgeschoben wird, wenn das Unternehmen in dem Lokal betrieben wird und es nur um Miete aus der Zeit vor der Eröffnung geht (§ 12c Insolvenzordnung). Sprechen Sie ihn sofort darauf an, denn nach der Räumung hilft die Regel nicht mehr.
    Wird der Betrieb geschlossen oder scheitert der Sanierungsplan, geht die Räumung weiter. Zahlen Sie auch das laufende Entgelt für das Lokal pünktlich, sonst kann sie ebenfalls fortgesetzt werden; ab welchem Rückstand, ist nicht ganz geklärt. Zahlen Sie den Betrag aus dem Sanierungsplan rechtzeitig und vollständig, wird sie auf Antrag eingestellt, und der Mietvertrag gilt als fortgesetzt. -/
theorem frage_raeumung_geschaeftslokal :
    Absonderung.raeumungAufschieben ⟨2026, 12, 22⟩ true true true none = some .besteht ∧ Absonderung.raeumungAufschieben ⟨2026, 12, 22⟩ false true true none = some .nichtGeregelt ∧ Absonderung.raeumungAufschieben ⟨2026, 12, 22⟩ true true true (some .planAbgelehnt) = some .ausgeschlossen ∧
    Absonderung.raeumungEinstellen true true true true false = .besteht ∧ Absonderung.raeumungEinstellen true true true true true = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.InsolvenzWirkungen
