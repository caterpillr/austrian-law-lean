import AustrianLawLean.IO.AufhebungWirkungen
import AustrianLawLean.IO.AussonderungSondermasse
import AustrianLawLean.IO.Eroeffnungsantrag
import AustrianLawLean.IO.Insolvenzforderungen
import AustrianLawLean.IO.Insolvenzgericht
import AustrianLawLean.IO.Kostendeckung

/-!
# Fragen: Forderungen und Antrag in der Insolvenz

Beispielfragen zu §§ 44 bis 71d IO. Die Antworten gelten im Modell (siehe Kopf der Module in `IO/`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzForderungenAntrag

open _root_.AustrianLawLean.IO
open Grundlagen (Datum)

/-- **Frage:** Mein Auto steht in einer Werkstatt, die gerade insolvent wurde. Bekomme ich es zurück?
    **Antwort:** Ja, in der Regel. Das Auto gehört Ihnen und fällt nicht in die Insolvenzmasse (§ 44 Insolvenzordnung). Nur solange die Werkstatt es behalten darf, etwa weil Sie es ihr vermietet haben, müssen Sie warten. Schreiben Sie dem Insolvenzverwalter und legen Sie den Typenschein oder Kaufvertrag bei; den Namen finden Sie in der Ediktsdatei der Justiz im Internet. Ist eine Reparatur offen, müssen Sie diese in der Regel zuerst bezahlen. Braucht der Betrieb eine fremde Sache, um weiterzuarbeiten, kann sich die Herausgabe um bis zu sechs Monate verzögern (§ 11).
    Wurde das Auto nach der Eröffnung verkauft, bekommen Sie stattdessen den Kaufpreis, wenn er noch getrennt vorhanden ist. Ist das Geld in der Masse schon mit anderem vermischt, haben Sie nur eine Masseforderung; sie wird vor den gewöhnlichen Schulden bezahlt. Hat der Käufer noch nicht bezahlt, muss Ihnen die Forderung gegen ihn abgetreten werden. -/
theorem frage_auto_in_insolventer_werkstatt :
    AussonderungSondermasse.aussonderung true (.eigentum .ja) = .besteht ∧ AussonderungSondermasse.aussonderung true (.eigentum .nein) = .ausgeschlossen ∧ AussonderungSondermasse.ersatzaussonderung ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ .getrennt = .entgelt ∧ AussonderungSondermasse.ersatzaussonderung ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ .vermengt = .masseforderung ∧ AussonderungSondermasse.ersatzaussonderung ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ .ausstehend = .abtretung := by
  decide

/-- **Frage:** Mein Arbeitgeber ist seit 12. November 2026 insolvent, ich arbeite weiter. Bekomme ich meinen Lohn?
    **Antwort:** Der Lohn ab 13. November ist eine Masseforderung: Er muss voll und bei Fälligkeit bezahlt werden, solange genug Geld in der Masse ist (§§ 46, 47 Insolvenzordnung). Der Lohn bis 12. November ist nur eine Insolvenzforderung. Melden Sie ihn beim Insolvenzgericht an; die Frist steht im Edikt.
    Für offenen Lohn gibt es in Grenzen Insolvenz-Entgelt. Den Antrag stellen Sie bei der IEF-Service GmbH, in der Regel binnen sechs Monaten ab der Eröffnung oder ab dem Ende des Arbeitsverhältnisses. Arbeiterkammer und Gewerkschaft helfen dabei. -/
theorem frage_lohn_nach_eroeffnung :
    let r := fun t => Masseforderungen.rang ⟨2026, 11, 12⟩ (.arbeitnehmer (.entgelt t))
    r ⟨2026, 11, 13⟩ = .masse ∧ r ⟨2026, 11, 12⟩ = .insolvenz := by
  decide

/-- **Frage:** Ein Kunde schuldet mir 8.000 Euro und ist insolvent. Wie viel bekomme ich?
    **Antwort:** Meist nur einen kleinen Teil. Zuerst werden die Kosten des Verfahrens und andere Masseforderungen bezahlt, und wer ein Pfand hat, bekommt dessen Erlös. Den Rest teilen sich alle Insolvenzgläubiger nach der Höhe ihrer Forderungen (§ 50 Insolvenzordnung). Ein Beispiel: Vermögen 100.000 Euro, davon gehen 30.000 Euro an Masseforderungen und 50.000 Euro an die Bank mit Pfand. Bei Forderungen von zusammen 200.000 Euro bleiben 10 Prozent, für Sie 800 Euro.
    Geld bekommen Sie nur, wenn Sie Ihre Forderung beim Insolvenzgericht anmelden. Die Frist steht im Edikt; eine spätere Anmeldung kostet meist extra. Zinsen zählen nur bis zur Eröffnung, und die Kosten der Anmeldung bekommen Sie nicht ersetzt (§ 58). -/
theorem frage_wie_viel_quote :
    Masseforderungen.quotenzahlung 10000000 3000000 5000000 20000000 800000 = 80000 ∧ Insolvenzforderungen.nebenforderung ⟨2026, 11, 12⟩ ⟨2026, 11, 13⟩ .insolvenz .zinsen = .ausgeschlossen ∧ Insolvenzforderungen.nebenforderung ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ .insolvenz .teilnahme = .ausgeschlossen := by
  decide

/-- **Frage:** Ich gehe in Privatkonkurs. Bin ich damit auch meine Verwaltungsstrafen los?
    **Antwort:** Nein. Geldstrafen nehmen am Insolvenzverfahren nicht teil (§ 58 Insolvenzordnung) und bleiben auch nach einer Restschuldbefreiung offen. Während des Verfahrens kann dafür nur auf Vermögen gegriffen werden, das nicht zur Masse gehört.
    Können Sie nicht zahlen, beantragen Sie bei der Behörde rechtzeitig Raten oder einen Aufschub, sonst droht eine Ersatzfreiheitsstrafe. Die staatlich anerkannte Schuldenberatung hilft kostenlos. -/
theorem frage_strafen_im_privatkonkurs : Insolvenzforderungen.ausgeschlossenerAnspruch false .geldstrafe = .ausgeschlossen := by
  decide

/-- **Frage:** Der Konkurs meines Schuldners ist aufgehoben, ich habe nur 10 Prozent bekommen. Ist der Rest verloren?
    **Antwort:** Das hängt davon ab, wie das Verfahren geendet hat. Gab es keinen Plan und kein Abschöpfungsverfahren, können Sie den Rest weiter verlangen, auch wenn Sie nichts angemeldet hatten (§ 60 Insolvenzordnung). Wurde Ihre Forderung festgestellt und hat der Schuldner sie nicht ausdrücklich bestritten, brauchen Sie keine Klage: Mit dem Auszug aus dem Anmeldungsverzeichnis können Sie Exekution führen (§ 61).
    Bei einem Sanierungsplan oder Zahlungsplan bekommen Sie nur, was der Plan vorsieht. Läuft ein Abschöpfungsverfahren, dürfen Sie nicht selbst Exekution führen. War der Schuldner eine GmbH, gibt es nach dem Konkurs meist nichts mehr zu holen. -/
theorem frage_rest_nach_konkurs :
    AufhebungWirkungen.zugriff .sonst (.insolvenz false) = .ganzerRest ∧ AufhebungWirkungen.exekutionAusVerzeichnis (some .sonst) true false .ja = .exekution .ganzerRest ∧ AufhebungWirkungen.exekutionAusVerzeichnis (some .abschoepfung) true false .ja = .unzulaessig ∧ AufhebungWirkungen.zugriff .sanierungsplan (.insolvenz true) = .nurNachPlan ∧ AufhebungWirkungen.zugriff .zahlungsplan (.insolvenz true) = .nurNachPlan ∧ AufhebungWirkungen.zugriff .abschoepfung (.insolvenz true) = .gesperrt := by
  decide

/-- **Frage:** Ich bin Geschäftsführerin einer GmbH. Wir können seit 1. März 2027 unsere Rechnungen nicht mehr zahlen. Was muss ich tun?
    **Antwort:** Sie müssen selbst einen Insolvenzantrag stellen, ohne schuldhaftes Zögern und spätestens 60 Tage nach Eintritt der Zahlungsunfähigkeit, hier also bis 30. April 2027 (§ 69 Insolvenzordnung). Die 60 Tage dürfen Sie nur ausnutzen, wenn Sie ernsthaft an einer Rettung arbeiten. Wer zu spät kommt, kann persönlich haften. Zuständig ist das Landesgericht am Ort des Betriebs, in Wien das Handelsgericht.
    Zahlungsunfähig ist nach der Rechtsprechung, wer mehr als 5 Prozent der fälligen Schulden nicht zahlen kann und das auch nicht in etwa drei Monaten aufholt. Auch Überschuldung genügt bei einer GmbH, wenn die Aussichten schlecht sind. Mit einem Sanierungsplan kann der Betrieb weiterlaufen, auf Antrag auch in Eigenverwaltung. Holen Sie sofort Rat bei Anwalt, Steuerberatung oder Wirtschaftskammer. -/
theorem frage_geschaeftsfuehrerin_zahlungsunfaehig :
    let t := fun (d : Datum) => d.toTag
    let a := fun (d : Datum) z => Insolvenzgruende.rechtzeitig ⟨t ⟨2027, 3, 1⟩, t d, false, z, false⟩
    Eroeffnungsantrag.antragspflicht .organ .ja = .besteht ∧ a ⟨2027, 4, 30⟩ false = true ∧ a ⟨2027, 5, 1⟩ false = false ∧ a ⟨2027, 3, 20⟩ true = false ∧ Eroeffnungsantrag.schuldnerart .juristischePerson = .mitUeberschuldungsgrund ∧
    Eroeffnungsantrag.zahlungsunfaehigNachQuote 10000000 9000000 .keine = .ja ∧ Eroeffnungsantrag.zahlungsunfaehigNachQuote 10000000 9000000 .binnenDreiMonaten = .nein ∧ Insolvenzgericht.gericht .juristischePerson false true false = some .landesgericht ∧ Insolvenzgericht.gericht .juristischePerson false true true = some .handelsgerichtWien := by
  decide +kernel

/-- **Frage:** Die Gesundheitskasse hat gegen mich einen Insolvenzantrag gestellt. Wenn ich jetzt alles nachzahle, ist die Sache dann erledigt?
    **Antwort:** Nicht von selbst. Das Gericht prüft weiter, ob Sie zahlungsunfähig sind, auch wenn die Kasse bezahlt ist, Ihnen Raten gibt oder ihren Antrag zurückzieht (§ 70 Insolvenzordnung). Zeigen Sie dem Gericht, dass Sie auch Ihre anderen fälligen Schulden zahlen können, etwa mit Kontoauszügen und Ratenvereinbarungen.
    Gehen Sie unbedingt zur Tagsatzung und bringen Sie ein Verzeichnis Ihres Vermögens mit. Können Sie nicht alle bezahlen, kann der Insolvenzverwalter die Zahlung an die Kasse unter Umständen später zurückholen. -/
theorem frage_nachzahlung_nach_insolvenzantrag :
    let a : Eroeffnungsantrag.Glaeubigerantrag := ⟨⟨2026, 11, 2⟩, .insolvenzforderung true, .ja, .ja, .nein, true, true⟩
    Eroeffnungsantrag.glaeubigerantrag a = some .besteht ∧ Eroeffnungsantrag.glaeubigerantrag { a with grundGlaubhaft := .nein } = some .ausgeschlossen := by
  decide

/-- **Frage:** Eine GmbH schuldet mir Geld. Ich habe einen Insolvenzantrag gestellt, jetzt verlangt das Gericht 4.000 Euro Vorschuss von mir. Muss ich zahlen?
    **Antwort:** Nein, niemand kann Sie dazu zwingen. Ihr Antrag ist damit auch nicht gleich verloren: Bei einer GmbH kommen vorher die Geschäftsführer und Gesellschafter mit mehr als der Hälfte der Anteile an die Reihe. Zahlt eine dieser Personen den Vorschuss oder steht fest, dass sie genug Vermögen dafür hat, wird das Verfahren trotzdem eröffnet (§§ 72, 72d Insolvenzordnung). Erst wenn beides ausscheidet, wird der Antrag abgewiesen, weil das Vermögen die Kosten nicht deckt (§ 71a). Teilen Sie dem Gericht mit, was Sie über diese Personen und ihr Vermögen wissen.
    Zahlen Sie, wird das Verfahren eröffnet, wenn auch die übrigen Voraussetzungen erfüllt sind. Den Vorschuss bekommen Sie aus der Masse zurück, wenn dort genug ist. Sonst können Sie ihn vom Geschäftsführer verlangen: bis 4.000 Euro ohne Verschulden, darüber hinaus, wenn er den Antrag schuldhaft nicht selbst gestellt hat. Auch eine Gesellschafterin mit mehr als der Hälfte der Anteile haftet bis 4.000 Euro (§ 71d). Lassen Sie sich mit dieser Forderung nicht länger als drei Jahre ab der Aufhebung Zeit. -/
theorem frage_kostenvorschuss_glaeubiger :
    Kostendeckung.naechsterSchritt false (.juristischePerson .offen .offen) .versaeumt = .ausnahmeKlaeren ∧ Kostendeckung.naechsterSchritt false (.juristischePerson .nein .ja) .versaeumt = .eroeffnen ∧ Kostendeckung.naechsterSchritt false (.juristischePerson .nein .nein) .versaeumt = .abweisen ∧
    Kostendeckung.naechsterSchritt false (.juristischePerson .nein .nein) .rechtzeitigErlegt = .eroeffnen ∧ Kostendeckung.rueckgriff true .masse = .besteht ∧ Kostendeckung.rueckgriff true (.antragspflichtig .ja) = .besteht ∧
    Kostendeckung.rueckgriffOhneVerschulden ⟨2026, 11, 2⟩ 400000 .organ = 400000 ∧ Kostendeckung.rueckgriffOhneVerschulden ⟨2026, 11, 2⟩ 400000 (.gesellschafter 600) = 400000 ∧ Kostendeckung.verjaehrt .offen ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ false = .ja := by
  decide +kernel

/-- **Frage:** Ich habe als Angestellte zu viele Schulden und will in Privatkonkurs. Zu welchem Gericht muss ich, und was kostet das?
    **Antwort:** Zuständig ist ohne Unternehmen das Bezirksgericht an Ihrem gewöhnlichen Aufenthalt, also meist an Ihrem Wohnort (§§ 63, 182 Insolvenzordnung). Es zählt der Tag, an dem Ihr Antrag bei Gericht einlangt; ein späterer Umzug ändert nichts.
    Fehlt Ihnen das Geld für die Kosten, ist das meist kein Hindernis: Legen Sie ein genaues Vermögensverzeichnis vor, sind Ihre Verhältnisse überschaubar und drohen den Gläubigern keine Nachteile, wenn Sie Ihr Vermögen selbst verwalten, kommt es auf die Kosten nicht an (§ 183b). Sonst brauchen Sie auch einen Zahlungsplan und müssen zeigen, dass Ihr Einkommen die Kosten voraussichtlich deckt (§ 183). Gehen Sie zuerst zur staatlich anerkannten Schuldenberatung; sie hilft kostenlos und kann Sie vor Gericht vertreten. -/
theorem frage_privatkonkurs_welches_gericht :
    Insolvenzgericht.gericht .natuerlichePerson false false false = some .bezirksgericht ∧ Kostendeckung.naechsterSchritt false (.mensch ⟨.ja, .nein, .nein, false, .ja⟩) .nichtAngeordnet = .eroeffnen ∧ Kostendeckung.naechsterSchritt false (.mensch ⟨.ja, .ja, .ja, false, .nein⟩) .nichtAngeordnet = .eroeffnen ∧ Insolvenzgericht.zustaendig ⟨[], ["Linz"], [], []⟩ = some (.aufenthalt, ["Linz"]) ∧ Insolvenzgericht.massgeblicherTag ⟨2026, 11, 2⟩ = some ⟨2026, 11, 2⟩ := by
  decide

end AustrianLawLean.Fragen.InsolvenzForderungenAntrag
