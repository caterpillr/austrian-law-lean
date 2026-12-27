import AustrianLawLean.VbgStrG.Erhaltung
import AustrianLawLean.VbgStrG.Pflichten
import AustrianLawLean.VbgStrG.Zustimmung
import AustrianLawLean.KtnStrG.Rechte
import AustrianLawLean.KtnStrG.Schutz
import AustrianLawLean.VbgStrG.Benuetzung

/-!
# Fragen: Zufahrt, Zaun, Wanderweg und Straßenbeitrag in Vorarlberg und Kärnten

Beispielfragen an die Module `VbgStrG.Erhaltung`, `VbgStrG.Zustimmung`, `KtnStrG.Rechte` und `KtnStrG.Schutz`. Die Antworten gelten im
Modell (siehe Dateikopf der Module), Stand der Landesgesetze laut RIS am 27. 12. 2026, und für Vorfälle ab dem Geltungsbeginn der
jeweiligen Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenVbgKtnRest

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.NOeStrG.Enteignung (beispielKalender)

/-- **Frage:** Sie kaufen in Vorarlberg ein Haus, für dessen Zufahrt die Gemeinde dem Vorbesitzer die Gebrauchserlaubnis gegeben hat.
Brauchen Sie eine neue, wenn die Zufahrt nicht geändert wird und sich ihre Benützung nicht wesentlich ändert?
**Antwort:** Nein. Die Gebrauchserlaubnis des Vorarlberger Straßengesetzes hat dingliche Wirkung; nach der hier vertretenen Lesart
gilt sie daher auch für Sie, solange sie aufrecht ist. Jede Änderung der Zufahrt selbst braucht dagegen eine neue Zustimmung. -/
theorem frage_vbg_zufahrt_kauf :
    AustrianLawLean.VbgStrG.Zustimmung.giltFuerNachfolger ⟨2026, 6, 1⟩ .zufahrt = some .ja ∧
    AustrianLawLean.VbgStrG.Benuetzung.zufahrt ⟨2026, 6, 1⟩ (.geaenderteBenuetzung false) false true = some .zustimmungVorhanden ∧
    AustrianLawLean.VbgStrG.Benuetzung.zufahrt ⟨2026, 6, 1⟩ .aenderung false true = some .zustimmungFehlt := by decide

/-- **Frage:** Der Straßenbau in Vorarlberg schneidet Ihren Acker so ab, dass Sie ihn nicht mehr sinnvoll bewirtschaften können, und
Zufahrten wären dem Straßenerhalter nicht zumutbar. Bekommen Sie trotzdem Geld, wenn er keine baut?
**Antwort:** Ja. In Vorarlberg genügt, dass keine Vorkehrungen getroffen werden und Sie den Acker nicht mehr zweckmäßig bewirtschaften
können; ob sie dem Straßenerhalter zumutbar gewesen wären, ist egal. Machen Sie den Anspruch innerhalb von zwei Jahren ab Kenntnis vom
Schaden geltend, sonst verlieren Sie ihn (§ 38 Abs 7 Straßengesetz). Ohne Einigung müssen Sie außerdem spätestens ein Jahr nach der
Geltendmachung die Festsetzung bei der Landesregierung beantragen. -/
theorem frage_vbg_acker :
    AustrianLawLean.VbgStrG.Erhaltung.entschaedigungBau ⟨2026, 6, 1⟩ false .ja = some .ja ∧
    AustrianLawLean.VbgStrG.Pflichten.bauEntschaedigungRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2028, 3, 3⟩ = some .nein ∧
    AustrianLawLean.VbgStrG.Enteignung.festsetzungRechtzeitig beispielKalender AustrianLawLean.VbgStrG.Erhaltung.ab2014
      ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = some .nein := by decide +kernel

/-- **Frage:** Die Behörde hat in Vorarlberg am 4. 3. 2026 rechtskräftig die Beseitigung Ihres Zauns verfügt. Können Sie die
Entschädigung noch am 1. 4. 2028 verlangen?
**Antwort:** Nein. In Vorarlberg müssen Sie den Anspruch innerhalb von zwei Jahren nach Rechtskraft geltend machen. -/
theorem frage_vbg_zaun_frist :
    AustrianLawLean.VbgStrG.Erhaltung.einfriedungAnspruchRechtzeitig beispielKalender true ⟨2026, 3, 4⟩ ⟨2028, 4, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie werden am 2. 3. 2026 schriftlich verständigt, dass ein zerstörter Wanderweg in Vorarlberg am 11. 5. 2026 über Ihr
Grundstück verlegt werden soll. Ist Ihre schriftliche Weigerung am 20. 4. 2026 noch rechtzeitig?
**Antwort:** Offen. Sechs Wochen ab der Verständigung sind vorbei, die Verlegung steht aber noch bevor; das Vorarlberger Gesetz sagt
nicht, welches Ende „dieser Frist“ gemeint ist. Sicher gewesen wäre Ihre Verweigerung bis zum 13. 4. 2026. -/
theorem frage_vbg_wanderweg :
    AustrianLawLean.VbgStrG.Zustimmung.verweigerungRechtzeitig beispielKalender ⟨2026, 3, 2⟩ ⟨2026, 5, 11⟩ ⟨2026, 4, 20⟩ =
      some .offen := by decide +kernel

/-- **Frage:** Darf die Gemeinde in Vorarlberg aus wirtschaftlichen Gründen die Wegefreiheit auf unproduktiven Flächen beschränken?
**Antwort:** Ja, wenn das erforderlich ist: § 37 des Vorarlberger Straßengesetzes nennt die Wirtschaft als Grund. Beschränken
kann die Gemeindevertretung durch Verordnung; ob die Beschränkung im Einzelfall erforderlich ist, ist damit nicht gesagt. -/
theorem frage_vbg_beschraenkung :
    AustrianLawLean.VbgStrG.Zustimmung.beschraenkungVerfuegbar ⟨2026, 6, 1⟩ 34 .wirtschaft .ja = some .ja := by decide

/-- **Frage:** Ein Grundstück steht in Kärnten im Grundbuch als öffentliches Gut, wurde nie durch Erklärung zur Straße gemacht und dient
nicht dem allgemeinen öffentlichen Verkehr. Ist es eine öffentliche Straße?
**Antwort:** Nein. In Kärnten macht die Eintragung ohne allgemeinen öffentlichen Verkehr keine öffentliche Straße. -/
theorem frage_ktn_oeffentliches_gut :
    AustrianLawLean.KtnStrG.Rechte.oeffentlichesGutIstStrasse ⟨2026, 6, 1⟩ false = some .nein := by decide

/-- **Frage:** Darf die Straßenverwaltung in Kärnten eine Leitung unter der Straße erlauben, wenn die Vereinbarung nicht vorsieht, dass
sie bei einem Umbau ohne Entschädigung erlischt?
**Antwort:** Nein. In Kärnten muss diese Klausel in der Vereinbarung stehen. -/
theorem frage_ktn_leitung :
    AustrianLawLean.KtnStrG.Rechte.abschlussNichtAusgeschlossen ⟨2026, 6, 1⟩
      { AustrianLawLean.KtnStrG.Rechte.musterVereinbarung with erloeschensklausel := false } = some .nein := by decide

/-- **Frage:** Ihr Grundstück in Kärnten liegt im Bebauungsplan, wird aber durch die neue Straße nicht aufgeschlossen. Müssen Sie den
Straßenbeitrag zahlen?
**Antwort:** Nein. In Kärnten zahlen den Straßenbeitrag nur Eigentümer von Grundstücken, die erfasst und aufgeschlossen sind. -/
theorem frage_ktn_beitrag :
    AustrianLawLean.KtnStrG.Rechte.beitragspflichtig ⟨2026, 6, 1⟩ true false true false = some false := by decide

/-- **Frage:** Kann die Straßenverwaltung in Kärnten verlangen, dass Sie Ihren Mais, der die Sicht nehmen würde, erst 4 Meter vom
Straßenrand pflanzen, ohne Sie zu entschädigen?
**Antwort:** Ja, wenn die Pflanzen in Kärnten die Sicht behindern würden (nicht an überregionalen Radwegen). -/
theorem frage_ktn_mais :
    AustrianLawLean.KtnStrG.Schutz.abstandVerlangbar ⟨2026, 6, 1⟩ false true 200 .ja = some .ja := by decide

end AustrianLawLean.Fragen.StrassenVbgKtnRest
