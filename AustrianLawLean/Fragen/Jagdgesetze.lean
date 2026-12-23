import AustrianLawLean.SbgJagdG.Jagdkarte
import AustrianLawLean.KtnJG.Jagdkarte
import AustrianLawLean.WrJagdG.Jagdkarte

/-!
# Fragen: Jagdkarten in Salzburg, Kärnten und Wien

Beispielfragen an die Module der Landesjagdgesetze Salzburg (`SbgJagdG`), Kärnten (`KtnJG`) und Wien (`WrJagdG`).
Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den genannten Annahmen über die Tatsachen. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Jagdgesetze

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Jagdkarten und Jagdgastkarten in drei Ländern -/

open AustrianLawLean.SbgJagdG.Jagdkarte in
/-- **Frage:** Ich bin 16 Jahre alt, habe die Jagdprüfung bestanden, den Beitrag an die Salzburger Jägerschaft bezahlt und
    keine Verurteilung. Bekomme ich in Salzburg eine Jahresjagdkarte?
    **Antwort:** Offen: § 42 Abs 2 nennt notwendige Voraussetzungen („nur ausstellen, wenn“); bei Ihnen fehlt nach den Annahmen keine davon. Ob Sie damit einen Anspruch auf die Karte haben, sagt das Modell nicht. Annahmen: Keine Verweigerungsgründe nach § 44 Abs 1 Z 2 und Z 4 (Gefahr und Gewähr sind
    entschieden), keine Sperre nach Z 3 oder 3a, kein Ausschluss durch das Ehrengericht (Z 5), kein Waffenverbot und keine entzogene waffenrechtliche Urkunde (sonst wäre die Karte nach § 46 Abs 1 Z 2 oder 3 wieder zu entziehen), und die wegen Ihres Alters für Jagdwaffen nötige waffenrechtliche Ausnahmebewilligung liegt vor. Die Altersgrenze ist 16 Jahre (§ 42 Abs 2 Z 1). -/
theorem frage_sbg_16_jahresjagdkarte :
    voraussetzungen42 { beispielBewerber 16 nein nein with waffenAusnahmeNoetig := true, waffenAusnahmeVorhanden := true } = AustrianLawLean.Grundlagen.Wertung.Wertung.ja := by decide

open AustrianLawLean.SbgJagdG.Jagdkarte in
/-- **Frage:** Ich bin 17 Jahre alt und kein Lehrling. Darf mir der Jagdinhaber in Salzburg eine Jagdgastkarte ausstellen?
    **Antwort:** Nein. Nach § 48 Abs 1 darf eine Jagdgastkarte nur an Personen mit vollendetem 18. Lebensjahr ausgestellt
    werden, außer an Lehrlinge eines anerkannten Jagdbetriebes oder Schüler von Försterschulen. Annahme: Die Person ist
    weder Lehrling noch Försterschüler. -/
theorem frage_sbg_17_gastkarte :
    gastkarte (gastBeispiel 17 false) AustrianLawLean.Grundlagen.Wertung.Wertung.nein =
      AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by decide

open AustrianLawLean.KtnJG.Jagdkarte in
/-- **Frage:** Ich bin 17 Jahre alt, habe die Zustimmung meines gesetzlichen Vertreters, die Jagdprüfung und den Erste-Hilfe-
    Kurs. Bekomme ich in Kärnten eine Jagdkarte?
    **Antwort:** Ja. Annahmen: Die Verläßlichkeit ist festgestellt, keine Verurteilung und keine Befürchtung nach § 37 Abs 4
    liegt vor, und kein sonstiger Ausschließungsgrund nach § 38 Abs 1 lit d bis j (etwa Waffenverbot oder Ausschluss aus der
    Jägerschaft). Mit Zustimmung ist 17 genug (§ 38 Abs 1 lit c). Die Karte berechtigt Sie dann nur zum Jagen in Begleitung und nicht zur Treib- oder Riegeljagd (§ 36 Abs 3 K-JG, nicht modelliert). -/
theorem frage_ktn_17_zustimmung :
    jagdkarte (beispielBewerber 17 true AustrianLawLean.Grundlagen.Wertung.Wertung.ja) =
      AustrianLawLean.Grundlagen.Wertung.Wertung.ja := by decide

open AustrianLawLean.KtnJG.Jagdkarte in
/-- **Frage:** Ich bin 15 Jahre alt, und meine Eltern haben zugestimmt. Bekomme ich in Kärnten eine Jagdkarte?
    **Antwort:** Nein. Minderjährige unter 16 Jahren sind nach § 38 Abs 1 lit b ausgeschlossen, auch mit Zustimmung. -/
theorem frage_ktn_15_nein :
    jagdkarte (beispielBewerber 15 true AustrianLawLean.Grundlagen.Wertung.Wertung.ja) =
      AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by decide

open AustrianLawLean.WrJagdG.Jagdkarte in
/-- **Frage:** Ich bin 17 Jahre alt, habe die Zustimmung meines gesetzlichen Vertreters, aber keine waffenrechtliche
    Ausnahmebewilligung für Jagdwaffen. Bekomme ich in Wien eine Landesjagdkarte?
    **Antwort:** Nein, sofern die waffenrechtlichen Vorschriften in Ihrem Fall eine Ausnahmebewilligung verlangen (Annahme): Dann ist die Ausstellung nach § 53 Abs 1 lit b zu verweigern. -/
theorem frage_wien_17_ohne_ausnahme :
    landesjagdkarte (beispielBewerber 17 true false AustrianLawLean.Grundlagen.Wertung.Wertung.nein) =
      AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by decide

open AustrianLawLean.WrJagdG.Jagdkarte in
/-- **Frage:** Ich habe eine gültige Landesjagdkarte aus Niederösterreich und keinen Wohnsitz im Ausland. Darf mir der
    Jagdausübungsberechtigte in Wien eine Jagdgastkarte ausstellen?
    **Antwort:** Ja. Nach § 51 Abs 1 lit a darf er eine Gastkarte an Personen ausfolgen, die eine in einem anderen
    Bundesland gültige Landesjagdkarte besitzen. Die Gastkarte gilt zwei Wochen ab Ausfolgung (§ 51 Abs 2). -/
theorem frage_wien_gastkarte_niederoesterreich :
    gastberechtigt { anderesBundeslandLandesjagdkarte := true, auslandKarteUndHaftpflicht := false } = some true := by
  decide

open AustrianLawLean.SbgJagdG.Jagdkarte in
/-- **Frage:** Ich wurde vor Jahren wegen eines Jagdvergehens verurteilt, die Verurteilung ist getilgt. Verweigert mir das in Salzburg die Jahresjagdkarte?
    **Antwort:** Nein, nicht nach § 44 Abs 1 Z 1: Mit der Tilgung erlöschen die nachteiligen Folgen der Verurteilung (§ 1 Abs 2 Tilgungsgesetz 1972). Ob sonstiges Verhalten nach Z 2 oder Z 4 entgegensteht, bleibt davon unberührt. -/
theorem frage_sbg_getilgt :
    verurteilungsGrund true false false = AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by decide

end AustrianLawLean.Fragen.Jagdgesetze
