import AustrianLawLean.VersG.Begriff
import AustrianLawLean.VersG.Anzeige
import AustrianLawLean.StVO.Verkehrsfremd
import AustrianLawLean.Faelle.Einzelkundgebung

/-!
# Fragen: Versammlung, Einzelkundgebung und Straßenbenützung

Beispielfragen an die Module von AP 98 (`VersG.Begriff`, `VersG.Anzeige`, `StVO.Verkehrsfremd`, Fall 7.13).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kundgebung

open VersG.Begriff VersG.Anzeige StVO.Verkehrsfremd

open Faelle.Einzelkundgebung in
/-- **Frage:** Eine einzelne Person steht mit einem Schild auf dem Gehsteig und protestiert. Muss das nach
    dem Versammlungsgesetz angezeigt werden, oder ist eine Person zu wenig?
    **Antwort:** Nein, es muss nicht angezeigt werden: Eine Versammlung ist eine „Zusammenkunft mehrerer
    Menschen“ mit der Absicht gemeinsamen Wirkens, eine einzelne Person ist nach dieser Definition keine
    Versammlung, und ohne Versammlung gibt es keine Anzeigepflicht nach § 2 Abs 1 VersG. Das ist eine
    Folgerung aus der Definition, keine Entscheidung über den Einzelnen. -/
theorem frage_einzelperson_anzeige :
    einordnen {} einzelneMitSchild ⟨false, false⟩ = .keineVersammlung ∧
    pflicht (einordnen {} einzelneMitSchild ⟨false, false⟩) {} = .keineVersammlung ∧
    folgeVon {} hauptfall .veranstalter = .keineAnzeigepflicht := by
  decide

/-- **Frage:** Fünf Personen halten auf einem Platz Plakate hoch und wollen nur ihre Meinung mitteilen.
    Reichen fünf Personen, damit eine anzeigepflichtige Versammlung vorliegt?
    **Antwort:** Nein, auf die Zahl kommt es nicht an, sondern auf das gemeinsame Wirken (VfGH B706/89,
    dort ebenfalls fünf Personen). Wer nur seine Meinung mitteilt, ohne sie mit anderen zu erörtern oder
    zu einer gemeinsamen Aktion zu bringen, veranstaltet keine Versammlung. Wollen die fünf dagegen mit
    Passanten diskutieren, ist es eine allgemein zugängliche, anzeigepflichtige Versammlung. -/
theorem frage_fuenf_personen :
    einordnen {} b706_89 ⟨false, false⟩ = .keineVersammlung ∧
    einordnen {} fuenfMitDiskussion ⟨false, false⟩ = .allgemeinZugaenglicheVersammlung ∧
    pflicht .allgemeinZugaenglicheVersammlung {} = .anzeigepflichtig := by
  decide

open Faelle.Einzelkundgebung in
/-- **Frage:** Die Anzeige einer Versammlung langt 47 Stunden vor Beginn bei der Behörde ein. Ist das
    noch rechtzeitig, und wen trifft die Strafe, wenn sie zu spät ist?
    **Antwort:** Nein, 47 Stunden sind zu spät, 48 Stunden genügen (§ 2 Abs 1 VersG: „spätestens
    48 Stunden“, gerechnet bis zum Einlangen, im Modell auf die Minute). Die Strafe nach § 19 VersG (bis
    720 Euro oder sechs Wochen Arrest) trifft nur den Veranstalter, nicht die Teilnehmer
    (VwGH Ro 2024/01/0001). Bei Spontanversammlungen sagt das Modell nichts (offen). -/
theorem frage_frist_47_stunden :
    rechtzeitig false (anzeigeVor 47) = false ∧ rechtzeitig false (anzeigeVor 48) = true ∧
    folgeVon {} varianteC47 .veranstalter = .strafbarNachParagraph19 ∧
    folgeVon {} varianteC47 .teilnehmer = .nichtStrafbarWegenAnzeige ∧
    paragraph19 = ⟨72000, 42⟩ := by
  decide

/-- **Frage:** Braucht jemand, der allein politische Flugblätter verteilt, eine Bewilligung nach § 82
    StVO, auf dem Gehsteig und auf der Fahrbahn?
    **Antwort:** Auf einem drei bis vier Meter breiten Gehsteig nein, wenn eine einzelne Person ohne Tisch
    politische Flugblätter zu einem aktuellen Anlass verteilt: Der VwGH verneint die Bewilligungspflicht
    zugunsten der freien Meinungsäußerung, weil sie den Verkehr von vornherein nur ganz geringfügig
    beeinträchtigt (92/02/0204), obwohl der Wortlaut des § 82 Abs 1 sie erfassen würde; ohne aktuellen Anlass
    (religiöse Zeitschriften, 95/02/0291) gilt das nicht. Auf der Fahrbahn ja, im Modell: Dort stellt 92/02/0204
    die Fahrbahn dem Gehsteig nur gegenüber. Ohne Bewilligung droht eine Strafe bis 726 Euro (§ 99 Abs 3 lit d
    StVO). Geringfügigkeit und aktueller Anlass sind Wertungen und im Modell Parameter. -/
theorem frage_flugblatt :
    bewilligungspflichtigWortlaut flugblattGehsteig = true ∧
    erfordernis .keineVersammlung flugblattGehsteig = .nichtBewilligungspflichtig ∧
    erfordernis .keineVersammlung flugblattFahrbahn = .bewilligungParagraph82 ∧
    erfordernis .keineVersammlung flugblattOhneAnlass = .bewilligungParagraph82 ∧
    strafdrohung (erfordernis .keineVersammlung flugblattFahrbahn) false false true
      = some ⟨72600, 14⟩ := by
  decide

/-- **Frage:** Eine angezeigte Versammlung findet auf der Straße statt. Braucht der Veranstalter außerdem
    eine Bewilligung nach § 82 StVO?
    **Antwort:** Nein: Die Benützung einer Straße zur Durchführung einer Versammlung unterliegt nicht der
    Bewilligungspflicht nach § 82 StVO, sondern nur der Anzeigepflicht nach dem VersG und allenfalls nach
    § 86 StVO (VwGH 88/02/0034), die eine bloße Ordnungsvorschrift ist (VfGH B203/78). Fehlt nur die Anzeige
    nach § 86, droht dem Veranstalter höchstens eine Strafe bis 72 Euro (§ 99 Abs 4 lit c StVO). Ein bloßer
    Informationsstand ist dagegen keine Versammlung und bewilligungspflichtig. -/
theorem frage_versammlung_strasse :
    erfordernis .allgemeinZugaenglicheVersammlung infostand = .nurAnzeigeParagraph86 ∧
    strafdrohung (erfordernis .allgemeinZugaenglicheVersammlung infostand) false false true
      = some ⟨7200, 2⟩ ∧
    erfordernis .keineVersammlung infostand = .bewilligungParagraph82 := by
  decide

/-- **Frage:** Darf die Behörde eine Versammlung auflösen, nur weil die Anzeige fehlt?
    **Antwort:** Nach dem Wortlaut des § 13 Abs 1 VersG ja (die Versammlung ist zu untersagen und „nach Umständen“ aufzulösen), nach der Rechtsprechung nein: Die Missachtung der
    Anzeigepflicht allein rechtfertigt die Auflösung nicht (VfGH B2229/94); es muss ein Schutzgut des Art 11
    Abs 2 EMRK gefährdet sein. Gesetzwidrige Vorgänge oder ein die öffentliche Ordnung bedrohender Charakter
    (§ 13 Abs 2) tragen die Auflösung für sich. Nach der Auflösung müssen alle Anwesenden den Ort verlassen,
    auch Beobachter (VfGH B1359/11). -/
theorem frage_aufloesung_nur_anzeige :
    massnahmeNachWortlaut ⟨true, false, false, false⟩ = true ∧
    massnahmeNachRechtsprechung ⟨true, false, false, false⟩ = false ∧
    massnahmeNachRechtsprechung ⟨true, true, false, false⟩ = true ∧
    massnahmeNachRechtsprechung ⟨false, false, true, false⟩ = true ∧
    verlassenspflicht true .beobachter = true := by
  decide

end AustrianLawLean.Fragen.Kundgebung
