import AustrianLawLean.TNG.Zahlung
import AustrianLawLean.TNG.Abgrenzung
import AustrianLawLean.TNG.Vertrag
import AustrianLawLean.TNG.Drittstaat

/-!
# Fragen: Timesharing und langfristige Urlaubsprodukte

Beispielfragen an die Module zum Teilzeitnutzungsgesetz 2011 (`TNG/Begriffe.lean`, `TNG/Ruecktritt.lean`,
`TNG/Zahlung.lean`, `TNG/Abgrenzung.lean`, `TNG/Werbung.lean`, `TNG/Vertrag.lean`, `TNG/Drittstaat.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Teilzeitnutzung

/-! ## Timesharing und Urlaubsclubs -/

open TNG.Ruecktritt in
/-- **Frage:** Ich habe am 10. Juli 2027 im Urlaub einen Timesharing-Vertrag unterschrieben und alle Unterlagen samt
    Rücktrittsformular sofort bekommen. Kann ich am 24. Juli noch per Brief zurücktreten?
    **Antwort:** Ja, nach § 8 TNG 2011 läuft die Frist 14 Tage ab dem Abschluss, und nach § 10 Abs 1 genügt es, den Brief
    am letzten Tag abzusenden. Der 24. Juli 2027 ist ein Samstag; nach Art 5 des Europäischen Übereinkommens über die
    Berechnung von Fristen (Voreinstellung des Zivilrechts im Modell; § 903 Satz 3 ABGB nennt den Samstag nicht) rückt das
    Ende auf Montag, den 26. Juli, sodass man auch dann noch absenden kann. Am 27. Juli wäre es zu spät. -/
theorem frage_ruecktritt_14_tage :
    rechtzeitig sofort.lage (tag 2027 7 24) true = some true ∧
    rechtzeitig sofort.lage (tag 2027 7 26) true = some true ∧
    rechtzeitig sofort.lage (tag 2027 7 27) true = some false := by decide

open TNG.Ruecktritt in
/-- **Frage:** Im Vertrag fehlte das Formblatt für den Rücktritt, und es kam auch später nie. Kann ich im März 2028 noch
    zurücktreten?
    **Antwort:** Ja, nach § 9 Abs 2 TNG 2011 kann der Rücktritt dann bis zum Ablauf von einem Jahr und 14 Tagen erklärt
    werden, bei einem Abschluss am 10. Juli 2027 bis 24. Juli 2028 (im Modell: erst ein Jahr, dann 14 Tage). -/
theorem frage_ohne_formblatt :
    rechtzeitig { sofort with ruecktrittsformular := none }.lage (tag 2028 3 15) true = some true ∧
    rechtzeitig { sofort with ruecktrittsformular := none }.lage (tag 2028 7 25) true = some false := by decide

open TNG.Ruecktritt in
/-- **Frage:** Bei meinem Timesharing-Vertrag (abgeschlossen ab dem 23. Februar 2011, also nach dem TNG 2011) habe ich
    das Vertragsdokument bekommen, aber die Informationen oder das Rücktrittsformular fehlten. Kann das Ende der
    Rücktrittsfrist dadurch mehr als 380 Tage nach dem Zeitpunkt nach § 8 Abs 2 (Abschluss oder späterer Erhalt des
    Vertragsdokuments) liegen, vor einer Verschiebung von einem Samstag, Sonntag oder Feiertag gerechnet?
    **Antwort:** Nein. Nach § 9 Abs 1 TNG 2011 kann der Rücktritt nach dem Ablauf von drei Monaten und 14 Tagen, nach
    § 9 Abs 2 nach dem Ablauf von einem Jahr und 14 Tagen ab diesem Zeitpunkt nicht mehr ausgeübt werden, und ein Jahr
    hat höchstens 366 Tage. Im Modell gilt das in beiden Lesarten des Zusammentreffens zweier Mängel
    (`Fristlage.frist_grenzen`; Annahme: der Zeitpunkt nach § 8 Abs 2 ist ein gültiges Datum ab 2000, die Grenze der
    Kalenderrechnung). Erreicht werden die 380 Tage bei einem Abschluss am 10. Juli 2027 ohne Rücktrittsformular (Ende
    24. Juli 2028, das Jahr enthält den 29. Februar 2028). Ein Ende an einem Samstag, Sonntag oder Feiertag
    rückt im Modell nach Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen auf den nächsten Werktag
    (`TNG.Ruecktritt.verschobenesEnde`; § 903 Satz 3 ABGB nennt nur Sonntag und anerkannten Feiertag); die Grenze von
    380 Tagen gilt vor dieser Verschiebung. -/
theorem frage_hoechstens_380_tage :
    (∀ f : Fristlage, f.beginnDatum.gueltig = true → 2000 ≤ f.beginnDatum.jahr →
      endeKumulativ f.lage ≤ f.lage.beginn + 380 ∧ endeGetrennt f.lage ≤ f.lage.beginn + 380) ∧
    endeGetrennt { sofort with ruecktrittsformular := none }.lage =
      ({ sofort with ruecktrittsformular := none } : Fristlage).lage.beginn + 380 :=
  ⟨fun f hd h2000 =>
    let h := Fristlage.frist_grenzen f hd h2000
    ⟨Nat.le_trans h.2.1 h.2.2, h.2.2⟩, by decide⟩

open TNG.Ruecktritt TNG.Zahlung in
/-- **Frage:** Der Verkäufer will am Tag der Unterschrift 500 € Anzahlung in bar. Darf er das?
    **Antwort:** Nein, nach § 12 Abs 1 TNG 2011 wird bei einem Teilzeitnutzungsvertrag vor Ablauf der Rücktrittsfrist
    nichts fällig, der Unternehmer darf nichts fordern oder annehmen. Bezahltes kann man zurückfordern, verzinst mit
    6 Prozentpunkten über dem Basiszinssatz (§ 12 Abs 3; der dritte Teil des Satzes entfaltet nur die Definition des
    Zinssatzes, *ausgewiesen*). -/
theorem frage_anzahlung :
    annahme .teilzeitnutzung sofort.lage (tag 2027 7 10) false = .gesperrt ∧
    rueckforderbarNach12 (annahme .teilzeitnutzung sofort.lage (tag 2027 7 10) false) 50000 = some 50000 ∧
    (∀ b : Int, rueckzahlungszinssatzBp b = b + 600) := ⟨by decide, by decide, fun _ => rfl⟩

open TNG.Zahlung in
/-- **Frage:** Ich bin in einem Urlaubsclub mit Rabatten (Vertrag über ein langfristiges Urlaubsprodukt) und habe die
    erste Jahresrate bezahlt. Kann ich schon kündigen?
    **Antwort:** Nein, nach § 16 TNG 2011 kann der Verbraucher erst ab Entrichtung der zweiten Ratenzahlung kündigen, dann
    jeweils zum nächsten Fälligkeitstermin, spätestens 14 Tage nach Erhalt der Zahlungsaufforderung. -/
theorem frage_kuendigung_erste_rate :
    kuendigungRechtzeitig 1 none 0 = false ∧ kuendigungRechtzeitig 2 none 0 = true := by decide

open TNG.Begriffe in
/-- **Frage:** Ich miete jeden Sommer dieselbe Ferienwohnung, der Vertrag läuft genau ein Jahr ab 1. Jänner 2027. Ist
    das ein Timesharing-Vertrag nach dem TNG?
    **Antwort:** Nein, ein Teilzeitnutzungsvertrag braucht nach § 2 Abs 1 Z 1 TNG 2011 eine Dauer von mehr als einem Jahr.
    Anders, wenn der Vertrag eine Verlängerungsmöglichkeit vorsieht: Sie zählt nach § 2 Abs 2 mit, und dann fällt er
    darunter (im Modell zählt der letzte Tag mit, eine Lesart). -/
theorem frage_ferienwohnung_ein_jahr :
    imAnwendungsbereich jahresvertrag = false ∧
    imAnwendungsbereich { jahresvertrag with letzterTag := ⟨2028, 12, 31⟩ } = true := by decide

open TNG.Abgrenzung in
/-- **Frage:** Ich habe im November 2026 bei einer Verkaufsveranstaltung im Urlaubshotel, zu der mich der Verkäufer eingeladen hat, nach
    Verkaufsgesprächen einen Timesharing-Vertrag über zehn Jahre um 15.000 Euro unterschrieben (nicht in den Geschäftsräumen
    des Verkäufers, kein Versicherungsvertrag). Gilt für meinen Rücktritt das Fern- und Auswärtsgeschäfte-Gesetz?
    **Antwort:** Nein, nach § 1 Abs 2 Z 9 FAGG gilt das FAGG nicht für Verträge im Geltungsbereich der Richtlinie 2008/122/EG;
    als solcher gilt im Modell ein Vertrag im Anwendungsbereich des TNG 2011 (*Anwendung*). Es gilt das Rücktrittsrecht nach
    § 8 Abs 1 TNG. Nach dem österreichischen Wortlaut schließt § 3 Abs 3 Z 4 KSchG (nur FAGG und VersVG) das Rücktrittsrecht
    nach § 3 KSchG nicht aus. Ob das TNG oder die Richtlinie es verdrängt, ist nicht entschieden (im Modell eine offene Wertung,
    siehe die nächste Frage). -/
theorem frage_verkaufsveranstaltung_urlaub :
    unterFagg zehnJahre true .offen = .nein ∧ tngRuecktrittsrecht zehnJahre = true ∧
    kschgRecht zehnJahre hotelVerkauf true false .offen = .ja := by decide

open TNG.Abgrenzung in
/-- **Frage:** Derselbe Kauf, geschlossen am 1. Juni 2028. Ich habe am selben Tag das Vertragsdokument und das
    Rücktrittsformular bekommen, die vorgeschriebenen Informationen (samt Formblatt nach § 5 Abs 2 TNG) aber nie, und auch keine
    Urkunde mit Belehrung nach dem KSchG. Wie lange kann ich zurücktreten?
    **Antwort:** Sicher ist nur der 15. September 2028: Bis dahin absenden. Ob danach noch etwas geht, ist offen. Nach dem TNG (§ 9 Abs 1)
    endet die Frist bei diesem Mangel nach drei Monaten und 14 Tagen, also am 15. September 2028; nach § 3 Abs 1 KSchG wären es zwölf
    Monate und 14 Tage (15. Juni 2029), wenn dieses Recht neben dem TNG besteht, und ob das TNG oder die Richtlinie es verdrängt, ist nicht
    entschieden. Beide Tage sind vor einer Verschiebung über freie Tage gerechnet (beide sind Freitage). -/
theorem frage_frist_ohne_informationen :
    endeFuerVertrag zehnJahre hotelVerkauf true false .offen .offen
        (TNG.Ruecktritt.fristende ohneInformationen.lage) (kschgEnde ohneInformationen none) = some .offen ∧
    TNG.Ruecktritt.endeKumulativ ohneInformationen.lage = (⟨2028, 9, 15⟩ : Grundlagen.Datum).toTag ∧
    kschgEnde ohneInformationen none = (⟨2029, 6, 15⟩ : Grundlagen.Datum).toTag := by decide

/-! ## Werbung, Vertragsform und Sprache -/

open TNG.Werbung TNG.Begriffe in
/-- **Frage:** Ein Urlaubsclub preist im März 2027 seine Teilzeitnutzungsrechte als gute Geldanlage an. Darf er das?
    **Antwort:** Nein. § 3 Abs 2 TNG 2011 verbietet es, Teilzeitnutzungs- und Nutzungsvergünstigungsverträge als
    Geldanlage zu bewerben oder anzubieten. Angenommen ist, dass der Club ein Unternehmer ist und sich an Verbraucher
    wendet. Bestraft wird nach § 18 Abs 1 Z 2, wer so „bewirbt oder verkauft“, mit bis zu 1 450 Euro, sofern die Tat nicht gerichtlich strafbar
    oder nach anderen Verwaltungsstrafbestimmungen strenger bedroht ist. -/
theorem frage_geldanlage :
    geldanlageVerbot ⟨2027, 3, 1⟩ .teilzeitnutzung ⟨true, true, false⟩ = .verboten ∧
    tatbestandZ2 ⟨2027, 3, 1⟩ .teilzeitnutzung ⟨true, true, false⟩ = some .ja := by decide

open TNG.Werbung TNG.Begriffe in
/-- **Frage:** Gilt das Verbot der Werbung als Geldanlage nach § 3 Abs 2 auch für einen Tauschsystemvertrag?
    **Antwort:** Nein. § 3 Abs 2 nennt nur Teilzeitnutzungs- und Nutzungsvergünstigungsverträge. Ob eine solche Werbung
    nach anderen Vorschriften unzulässig ist, sagt das Modell nicht. -/
theorem frage_geldanlage_tausch :
    geldanlageVerbot ⟨2027, 3, 1⟩ .tauschsystem ⟨true, true, false⟩ = .nichtAusAbs2 := by decide

open TNG.Werbung in
/-- **Frage:** In der Einladung zu einem „Gratis-Abendessen“, bei dem mir im Juni 2027 Timesharing angeboten werden
    soll, steht nichts vom Verkauf. Ist das in Ordnung?
    **Antwort:** Nein. § 4 Abs 1 TNG 2011 verlangt, dass der Unternehmer in der Einladung den Geschäftszweck und die Art
    der Veranstaltung deutlich darlegt. Angenommen ist, dass der Geschäftszweck nicht deutlich dargelegt ist. -/
theorem frage_einladung_abendessen (artDargelegt : Grundlagen.Wertung.Wertung) :
    einladungsPflicht ⟨2027, 6, 1⟩ true (some ⟨.nein, artDargelegt⟩) = .erfuellt .nein :=
  (einladung_beide ⟨2027, 6, 1⟩ (by decide) artDargelegt).1

open TNG.Vertrag in
/-- **Frage:** Ich wohne in Österreich, bin Italienerin und soll im Juli 2027 einen Timesharing-Vertrag unterschreiben.
    Kann ich ihn auf Italienisch verlangen?
    **Antwort:** Ja. Nach § 7 Abs 1 TNG 2011 wählt die Verbraucherin zwischen den Sprachen des Wohnsitzstaats und denen
    des Staats, dem sie angehört, soweit sie Amtssprachen der Europäischen Union sind: hier Deutsch oder Italienisch
    (angenommen ist, dass keine weiteren Amtssprachen dieser Staaten in Betracht kommen).
    Wählt sie Italienisch und gibt es das Dokument nur auf Deutsch, ist die Wahl nicht gewahrt. -/
theorem frage_vertrag_italienisch :
    waehlbar beispielAmtssprache musterVerbraucherin = ["de", "it"] ∧
    spracheGewahrt beispielAmtssprache musterVerbraucherin "it" ["de"] = some false := by decide

open TNG.Vertrag in
/-- **Frage:** Der Vertrag über eine bestimmte Ferienwohnung in Italien ist nur auf Deutsch, ich wohne in Österreich.
    Bekomme ich eine Übersetzung?
    **Antwort:** Ja. Nach § 7 Abs 2 TNG 2011 ist zusätzlich eine beglaubigte Übersetzung in eine Amtssprache der Union
    des Staats zur Verfügung zu stellen, in dem die Wohnung liegt, hier Italienisch (angenommen ist, dass dort keine weitere
    Amtssprache der Union gilt). -/
theorem frage_uebersetzung :
    uebersetzungNach7 ⟨2027, 7, 10⟩ beispielAmtssprache true true (some ["it"]) ["de"] = .pflicht ["it"] := by decide

open TNG.Vertrag in
/-- **Frage:** Ich habe den Vertrag nicht unterschrieben, nur der Verkäufer. Ist er wirksam (Abschluss im Juli 2027)?
    **Antwort:** Nein. Nach § 6 Abs 1 TNG 2011 bedarf der Vertrag zu seiner Rechtswirksamkeit der Unterschrift oder
    qualifizierten elektronischen Signatur der Vertragsparteien. -/
theorem frage_ohne_unterschrift :
    unterschriftenFormGewahrt ⟨2027, 7, 10⟩ { musterDokument with unterschriftVerbraucher := false } = some false := by
  decide

open TNG.Vertrag in
/-- **Frage:** Ich habe nur unterschrieben, aber die Hinweise zum Rücktritt und zum Anzahlungsverbot nicht gesondert.
    Wird der Unternehmer dafür nach § 18 bestraft?
    **Antwort:** Offen. § 6 Abs 4 Satz 2 TNG 2011 verlangt die gesonderte Unterzeichnung, § 18 Abs 1 Z 5 nennt aber nur
    das Unterlassen, auf Rücktrittsrecht, Frist und Anzahlungsverbot aufmerksam zu machen; ob das Fehlen der
    gesonderten Unterschrift unter Z 4 fällt, ist nicht entschieden. -/
theorem frage_gesonderte_unterschrift :
    maengel ⟨2027, 7, 10⟩ { musterDokument with gesondertUnterzeichnet := false } = some [.gesonderteUnterschriftFehlt] ∧
    tatbestandZ4 ⟨2027, 7, 10⟩ true true { musterDokument with gesondertUnterzeichnet := false } = some .offen ∧
    strafziffer .gesonderteUnterschriftFehlt = none := by decide

open TNG.Vertrag in
/-- **Frage:** Der Verkäufer hat nach dem Formblatt die Wartungsgebühr geändert, ohne im Vertrag darauf hinzuweisen,
    ich habe aber zugestimmt. Gilt die Änderung?
    **Antwort:** Nein. Nach § 6 Abs 2 TNG 2011 ist eine Änderung nur wirksam, wenn im Vertrag ausdrücklich auf sie
    hingewiesen wird und sie zudem vor Abschluss gesondert mitgeteilt wurde. -/
theorem frage_aenderung_ohne_hinweis (n : Notwendigkeit) (g : Bool) :
    aenderungWirksam ⟨2027, 7, 10⟩ false .ja n g = some .nein := aenderung_ohne_hinweis _ (by decide) _ _ _

open TNG.Drittstaat in
/-- **Frage:** Mein Timesharing-Vertrag vom Juli 2027 unterliegt dem Recht eines Staats außerhalb der Europäischen
    Union, die Wohnung liegt dort, der Anbieter wirbt in Österreich. Habe ich die Rechte nach § 17 TNG 2011?
    **Antwort:** Nein, wenn sich der Vertrag unmittelbar auf die Wohnung bezieht: Z 1 verlangt eine unbewegliche Sache in
    der Union, Z 2 gilt nur für Verträge, die sich nicht unmittelbar auf eine unbewegliche Sache beziehen. Ob andere
    Vorschriften schützen, ist nicht modelliert. -/
theorem frage_drittstaat_wohnung :
    schutz ⟨2027, 7, 1⟩ { musterClub with unmittelbarUnbeweglich := .ja } = .ausParagraph17 .nein := by decide

end AustrianLawLean.Fragen.Teilzeitnutzung
