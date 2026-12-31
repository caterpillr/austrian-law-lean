import AustrianLawLean.NOeStrG.Bewilligung
import AustrianLawLean.NOeStrG.Umgebung
import AustrianLawLean.NOeStrG.Betrieb
import AustrianLawLean.NOeStrG.Laerm

/-!
# Fragen: Straßenbau, Lärmschutz und Winterdienst in Niederösterreich

Beispielfragen an die Module `NOeStrG.Bewilligung`, `NOeStrG.Umgebung`, `NOeStrG.Betrieb` und `NOeStrG.Laerm` (NÖ Straßengesetz 1999,
Stand laut RIS am 31. 12. 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NOeStrassenBewilligung

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie wohnen in Niederösterreich neben einem Grundstück, auf dem eine Straße umgebaut werden soll. Das Verfahren wurde im
    März 2026 beantragt, braucht keine Umweltverträglichkeitsprüfung und wird nicht verhandelt. Am Montag, 1. Juni 2026, wird Ihnen die Verständigung zugestellt, mit dem Hinweis,
    dass Sie ohne Einwendungen Ihre Parteistellung verlieren. Sie haben bis 16. Juni weder etwas abgegeben noch abgeschickt. Sind Sie noch
    Partei des Verfahrens? **Antwort:** Nein, ohne Einwendungen binnen zwei Wochen erlischt Ihre Parteistellung. Die Aufgabe zur Post
    in dieser Zeit hätte genügt.
    (§ 12 Abs 3 NÖ Straßengesetz 1999) -/
theorem frage_noe_einwendungen :
    AustrianLawLean.NOeStrG.Bewilligung.parteistellungErloschen .avg33 AustrianLawLean.NOeStrG.Bewilligung.beispielKalender
      ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ none none false true = some ja := by
  decide

/-- **Frage:** Ihr Haus in Niederösterreich grenzt an eine geplante Straße. Sie fürchten nur mehr Lärm, sonst ist nichts betroffen. Sind
    Sie als Nachbar Partei des Bewilligungsverfahrens? **Antwort:** Nein, Partei sind Nachbarn nur, wenn Standsicherheit und Trockenheit,
    die Belichtung der Hauptfenster oder die Zufahrt berührt sind. (§ 13 Abs 1 und 2 NÖ Straßengesetz 1999) -/
theorem frage_noe_nachbar_laerm :
    AustrianLawLean.NOeStrG.Bewilligung.parteistellung (.nachbar ⟨true, true, false, ⟨nein, nein, nein, ja⟩⟩) = nein := by
  decide

/-- **Frage:** Eine Gemeinde in Niederösterreich will 2026 eine öffentliche Straße neu bauen. Rechte anderer Parteien werden nicht
    berührt. Braucht sie dafür eine Bewilligung der Behörde nach dem Straßengesetz? **Antwort:** Nein, seit 2026 gilt die Ausnahme auch
    für den Neubau; davor galt sie nur für die Umgestaltung. (§ 12 Abs 1 NÖ Straßengesetz 1999) -/
theorem frage_noe_neubau :
    AustrianLawLean.NOeStrG.Bewilligung.bewilligungNoetig ⟨2026, 6, 1⟩ ⟨.bau, true, nein, nein⟩ = some nein := by
  decide

/-- **Frage:** In Niederösterreich liegt Ihr Grund im Bereich einer bewilligten neuen Landesstraße. Sie haben um Zustimmung zu einem Anbau
    ersucht und keine Antwort bekommen. Gilt die Zustimmung nach sechs Wochen als erteilt? **Antwort:** Nein, nach sechs Wochen können Sie
    aber bei der Behörde eine Ausnahmebewilligung beantragen. (§ 13a Abs 1 NÖ Straßengesetz 1999) -/
theorem frage_noe_baugebiet_schweigen :
    AustrianLawLean.NOeStrG.Umgebung.behoerdeAnrufbar .avg33 AustrianLawLean.NOeStrG.Umgebung.beispielKalender
      ⟨2026, 6, 1⟩ ⟨2026, 7, 14⟩ false = some ja := by
  decide

/-- **Frage:** Die Bewilligung für eine neue Landesstraße in Niederösterreich ist seit mehr als drei Jahren rechtskräftig, und Ihr Grund liegt
    in diesem Bereich. Ihr Ersuchen um eine Ausnahme wurde weder vom Land noch von der Behörde bewilligt. Können Sie verlangen, dass das
    Land den Grund übernimmt? **Antwort:** Ja, Sie haben Anspruch auf Einlösung. (§ 13a Abs 2 NÖ Straßengesetz 1999) -/
theorem frage_noe_einloesung :
    AustrianLawLean.NOeStrG.Umgebung.einloesungsAnspruch ⟨2023, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨true, true, false, false⟩ = some ja := by
  decide

/-- **Frage:** Gegen den Straßenlärm an einer Landesstraße will das Land Niederösterreich an Ihrem Haus Lärmschutzfenster einbauen,
    weil der Lärm unzumutbar wäre; die Fenster sind geeignet und ihre Erhaltung ist gesichert. Sie lehnen ab. Werden Sie so behandelt, als wären die Fenster eingebaut? **Antwort:** Ja. (§ 10 Abs 1 NÖ Straßengesetz 1999) -/
theorem frage_noe_fenster_abgelehnt :
    AustrianLawLean.NOeStrG.Umgebung.wieGesetztZuBehandeln ⟨2026, 6, 1⟩ ⟨true, ja, ja, false, ja⟩ true = some ja := by
  decide

/-- **Frage:** Eine Gemeinde in Niederösterreich will den Winterdienst auf einer Gemeindestraße einstellen, weil er sehr teuer ist. Die Straße
    wird gebraucht, und es gibt keine zumutbare Umleitung. Darf sie das? **Antwort:** Nein, hohe Kosten allein reichen nicht.
    (§ 8 Abs 2 NÖ Straßengesetz 1999) -/
theorem frage_noe_wintersperre :
    AustrianLawLean.NOeStrG.Betrieb.wintersperreZulaessig ⟨2026, 12, 15⟩ ja nein ja = some nein := by
  decide

/-- **Frage:** In einem Tunnel einer Landesstraße in Niederösterreich wurde Ihr Kennzeichen gefilmt, und es gab keine Gefahr. Darf die
    Aufnahme nach vier Tagen noch unverändert gespeichert sein? **Antwort:** Nein, nach 72 Stunden ist sie zu löschen oder unkenntlich zu
    machen. (§ 8a Abs 3 NÖ Straßengesetz 1999) -/
theorem frage_noe_tunnelvideo :
    AustrianLawLean.NOeStrG.Betrieb.aufzeichnung ⟨2026, 12, 15⟩ 96 false nein = some .loeschenOderUnkenntlich := by
  decide

end AustrianLawLean.Fragen.NOeStrassenBewilligung
