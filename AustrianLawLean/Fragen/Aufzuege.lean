import AustrianLawLean.WrAufzG.Betrieb
import AustrianLawLean.WrAufzG.Sicherheitspruefung
import AustrianLawLean.OoeAufzG.Betrieb
import AustrianLawLean.OoeAufzG.Sicherheitspruefung
import AustrianLawLean.WrAufzG.Pruefung
import AustrianLawLean.KtnAG.Pruefung
import AustrianLawLean.OoeAufzG.Pruefung
import AustrianLawLean.NOeAufzO.Pruefung
import AustrianLawLean.TirAufzHG.Pruefung

/-!
# Fragen: Aufzüge und Hebeanlagen der Länder

Beispielfragen an die Module der Aufzugsgesetze von Wien, Kärnten, Tirol, Oberösterreich und Niederösterreich (Wien und
Oberösterreich auch zu Mängeln, Sperre, Strafe und Sicherheitsprüfung). Die Antworten
gelten im Modell (siehe Dateikopf der Module) für die dort genannte Fassung. Keine Rechtsauskunft. Siehe README.

## Die übrigen Länder

* **Steiermark** (Steiermärkisches Hebeanlagengesetz 2015, Gesetzesnummer 20001290) und **Salzburg** (Salzburger
  Hebeanlagengesetz, Gesetzesnummer 20001002, und Salzburger Hebeanlagenverordnung, Gesetzesnummer 20001048): noch nicht
  formalisiert.
* **Burgenland** und **Vorarlberg**: kein eigenes Aufzugsgesetz gefunden (Titelsuche im RIS nach ‚Aufzug‘ und ‚Hebeanlage‘). Das
  heißt nicht, dass es dort keine Regeln gibt, etwa im Baurecht.
-/

namespace AustrianLawLean.Fragen.Aufzuege

open AustrianLawLean.Grundlagen.Wertung

/-! ## Aufzüge: Prüfpflicht und Prüffristen -/

open AustrianLawLean.WrAufzG.Pruefung in
/-- **Frage:** In Wien hängt der Fahrkorb meines Personenaufzugs an einem einzigen Tragmittel, und der Aufzug liegt nicht
    innerhalb einer Wohnung oder sonstigen Nutzungseinheit. Muss er alle sechs Monate überprüft werden?
    **Antwort:** Ja, nach § 11 Abs 2 des Wiener Aufzugsgesetzes 2006 beträgt der Abstand sechs Monate. Nach § 11 Abs 1 beauftragt
    die Betreiberin oder der Betreiber damit eine Aufzugsprüferin oder einen Aufzugsprüfer. -/
theorem frage_wien_tragmittel_sechs_monate :
    intervall ⟨2026, 1, 15⟩ .personenMitEinemTragmittel false = some 6 := by decide

open AustrianLawLean.WrAufzG.Pruefung in
/-- **Frage:** Der Stichtag für die Überprüfung meines Wiener Personenaufzugs, der durchgehend in Betrieb ist, war der
    15. Jänner 2026. Ist eine Überprüfung am 16. April 2026 noch rechtzeitig?
    **Antwort:** Nein, die Frist darf um höchstens drei Monate überschritten werden; am 15. April 2026, einem Mittwoch, wäre sie
    noch rechtzeitig gewesen (§ 11 Abs 2). Beauftragen Sie sofort eine Aufzugsprüferin oder einen Aufzugsprüfer; der
    Stichtag für die nächste Überprüfung verschiebt sich dadurch nicht. -/
theorem frage_wien_drei_monate_und_ein_tag :
    rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = .nein ∧
      rechtzeitig .personenSonstigOderFahrtreppe false ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .ja := by decide +kernel

open AustrianLawLean.KtnAG.Pruefung in
/-- **Frage:** Ein Kleingüteraufzug in Kärnten hat 90 kg Nutzmasse. Genügt eine Überprüfung alle drei Jahre?
    **Antwort:** Ja, nach § 8 Abs 3 des Kärntner Aufzugsgesetzes ist er zumindest alle drei Jahre (36 Monate) zu überprüfen,
    weil die Nutzmasse höchstens 100 kg beträgt. Die Betreiberin oder der Betreiber beauftragt dafür einen Aufzugsprüfer
    (§ 8 Abs 1). -/
theorem frage_kaernten_kleingueter_drei_jahre :
    intervall ⟨2026, 1, 15⟩ (kleinGueterGruppe 90) = some 36 := by decide

/-- **Frage:** Darf ein Güteraufzug (kein Kleingüteraufzug) in Wien seltener überprüft werden als in Tirol?
    **Antwort:** Ja. Wien verlangt die Überprüfung alle 24 Monate (§ 11 Abs 2), Tirol zumindest einmal jährlich (§ 10 Abs 3).
    In beiden Ländern beauftragt die Betreiberin oder der Betreiber den Prüfer (in Tirol: Hebeanlagenprüfer). -/
theorem frage_gueteraufzug_wien_tirol :
    WrAufzG.Pruefung.intervall ⟨2027, 1, 15⟩ .gueterUndHubtisch false = some 24 ∧
      TirAufzHG.Pruefung.intervall ⟨2027, 1, 15⟩ .aufzugOderHebeeinrichtung = some 12 := by decide

open AustrianLawLean.OoeAufzG.Pruefung AustrianLawLean.Grundlagen.Pruefabstand in
/-- **Frage:** Der letzte Stichtag meines Personenaufzugs in einem Mehrparteienhaus in Oberösterreich war der 15. Jänner 2026.
    Ist eine Überprüfung ein Jahr später noch rechtzeitig, wenn die Behörde nichts Kürzeres angeordnet hat?
    **Antwort:** Ja. Geprüft wird zumindest jährlich (§ 6 Abs 1 Oö. Aufzugsverordnung 2010), der nächste Stichtag ist der 15.
    Jänner 2027, und er darf um höchstens drei Monate überschritten werden. Als Aufzugseigentümerin oder
    Aufzugseigentümer betrauen Sie eine Aufzugsprüferin oder einen Aufzugsprüfer (§ 8 Abs 1 des Oö. Aufzugsgesetzes 1998). Für
    Aufzüge in Betriebsstätten unter Gewerbe-, Arbeitsinspektions- oder Bergrecht gilt das nicht (§ 1 Abs 2). -/
theorem frage_ooe_ein_jahr :
    intervall ⟨2026, 1, 15⟩ .uebrige false none = some 12 ∧
      rechtzeitig .uebrige false none (naechsterStichtag ⟨2026, 1, 15⟩ 12 1) ⟨2027, 1, 15⟩ = .ja := by decide +kernel

open AustrianLawLean.NOeAufzO.Pruefung AustrianLawLean.Grundlagen.Pruefabstand in
/-- **Frage:** Der letzte Stichtag meines Personenaufzugs in einem Haus mit sechs Wohnungen in Niederösterreich war der
    15. Jänner 2026. Ist eine Überprüfung ein Jahr später noch rechtzeitig?
    **Antwort:** Ja. Der Abstand beträgt 12 Monate (§ 12 Abs 2 der NÖ Aufzugstechnikverordnung 2017), der nächste Stichtag ist der
    15. Jänner 2027, und die Frist darf um höchstens drei Monate überschritten werden. Als Eigentümerin oder Eigentümer betrauen
    Sie damit eine Inspektionsstelle und teilen das der Baubehörde mit (§ 7 Abs 2 der NÖ Aufzugsordnung 2016). -/
theorem frage_noe_ein_jahr :
    intervall ⟨2026, 1, 15⟩ .aufzug false = some 12 ∧
      rechtzeitig (naechsterStichtag ⟨2026, 1, 15⟩ 12 1) ⟨2027, 1, 15⟩ = .ja := by decide +kernel

/-! ## Wien und Oberösterreich: Mängel, Sperre, Nachrüstung -/

open AustrianLawLean.WrAufzG.Betrieb in
/-- **Frage:** Ich bin in Wien im Aufzug eingeschlossen. Genügt es, wenn die Befreiung 40 Minuten nach meinem Notruf beginnt?
    **Antwort:** Nein. Die Befreiung muss unverzüglich beginnen, spätestens 30 Minuten nach dem Notruf (§ 12 Abs 10 Wiener
    Aufzugsgesetz 2006). Die 30 Minuten sind nur die äußerste Grenze. -/
theorem frage_wien_befreiung_nach_vierzig_minuten :
    befreiungRechtzeitig ⟨2026, 12, 25⟩ 40 .offen = some .nein ∧
      befreiungRechtzeitig ⟨2026, 12, 25⟩ 20 .offen = some .offen := by decide

open AustrianLawLean.WrAufzG.Betrieb in
/-- **Frage:** In unserem Wiener Haus ist der Aufzugswärter abhandengekommen; ein Betreuungsunternehmen gibt es nicht; eine Gefahr sieht niemand. Muss die Behörde den
    Aufzug auf der Stelle sperren?
    **Antwort:** Stellen Sie den Aufzug sofort ab, denn ohne Wärter oder Betreuungsunternehmen macht niemand die
    Betriebskontrollen (§ 13 Abs 1 Z 3 Wiener Aufzugsgesetz 2006). Beauftragen Sie dann wieder jemanden. Die Behörde muss nicht
    sofort sperren, wenn offensichtlich keine Gefahr besteht (§ 13 Abs 3a). Sperren muss sie den Aufzug trotzdem (§ 13 Abs 3 Z 4). -/
theorem frage_wien_ohne_waerter_keine_sofortsperre :
    ausserBetriebZuSetzen ⟨2026, 12, 25⟩ false false true = some true ∧
      sperre ⟨2026, 12, 25⟩ [.ohneWaerter] .ja = some .aufschiebbar := by decide

open AustrianLawLean.WrAufzG.Sicherheitspruefung in
/-- **Frage:** Bei der Sicherheitsprüfung unseres Wiener Aufzugs im März 2009 wurde eine Gefahr der Stufe „mittel“ gefunden, die
    der Aufzugsprüfer schon bei seiner Überprüfung im Mai 2007 festgestellt hatte. Haben wir bis 2019 Zeit?
    **Antwort:** Nein. Die fünf Jahre ab der Überprüfung nach § 22 Abs 3 werden durch die Sicherheitsprüfung nicht erstreckt
    (Abs 6): maßgeblich ist Mai 2012. -/
theorem frage_wien_frist_nicht_erstreckt :
    massnahmenFrist (some ⟨2007, 5, 2⟩) (some (⟨2009, 3, 2⟩, .mittel)) = some ⟨2012, 5, 2⟩ := by decide

open AustrianLawLean.OoeAufzG.Betrieb in
/-- **Frage:** Unser Aufzug in Oberösterreich wurde abgestellt, weil er wegen eines Mangels nicht betriebssicher schien; der Mangel ist behoben. Darf er nach einer
    Betriebskontrolle durch den Wärter wieder fahren?
    **Antwort:** Nein. Nach der Behebung braucht es eine Abnahmeprüfung durch den Aufzugsprüfer (§ 10 Abs 1 Oö.
    Aufzugsgesetz). Das Landesgesetz gilt nicht für Aufzüge in Betriebsstätten unter Gewerbe-, Arbeitsinspektions- oder
    Bergrecht (§ 1 Abs 2). -/
theorem frage_ooe_wiederbetrieb_braucht_abnahme : wiederbetreibbar true false = false := by decide

open AustrianLawLean.OoeAufzG.Betrieb in
/-- **Frage:** Die Anzeige der Fertigstellung unseres neuen Aufzugs in Oberösterreich liegt vollständig bei der Gemeinde, der
    Abnahmebefund ist mängelfrei. Dürfen wir schon fahren, bevor die acht Wochen um sind?
    **Antwort:** Ja, vorläufig, solange die Behörde ihn nicht untersagt hat (§ 7 Abs 4 Oö. Aufzugsgesetz). Das gilt für einen
    eigens angezeigten Aufzug; bei einem Aufzug, der mit dem Gebäude errichtet wurde, gilt die Bauordnung. Für Aufzüge in
    Betriebsstätten unter Gewerbe-, Arbeitsinspektions- oder Bergrecht gilt das Landesgesetz nicht (§ 1 Abs 2). -/
theorem frage_ooe_provisorische_benuetzung :
    benuetzung ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ false none false true = some .provisorisch := by decide +kernel

open AustrianLawLean.OoeAufzG.Sicherheitspruefung in
/-- **Frage:** Unser Personenaufzug in Oberösterreich aus dem Jahr 1980 hat noch keine sicherheitstechnische Prüfung. Sind wir
    am 25. Dezember 2026 schon säumig?
    **Antwort:** Offen, denn das Gesetz sagt nicht, ob die zwei Jahre ab 2010 oder ab 2025 zählen (§ 6a Abs 4 Oö.
    Aufzugsverordnung). Ab 1. August 2025 gerechnet enden sie erst 2027, ab 2010 wären sie längst vorbei. Wer sichergehen will,
    lässt jetzt prüfen. Für Aufzüge in Betriebsstätten unter Gewerbe-, Arbeitsinspektions- oder Bergrecht gilt das Landesrecht
    nicht (§ 1 Abs 2 Oö. Aufzugsgesetz). -/
theorem frage_ooe_sicherheitspruefung_1980 : rechtzeitig 1980 false ⟨2026, 12, 25⟩ = .offen := by decide +kernel

end AustrianLawLean.Fragen.Aufzuege
