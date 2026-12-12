"""Generate the preview's downloadable line sheets using public product fields only."""
import textwrap


def write_sheet(path, title, paragraphs):
    rows = [line for paragraph in paragraphs for line in (textwrap.wrap(paragraph, 85) or [""])]
    pages = [rows[i:i + 36] for i in range(0, len(rows), 36)] or [[]]

    def literal(value):
        return value.replace("\\", "\\\\").replace("(", "\\(").replace(")", "\\)").encode("cp1252", "replace")

    kids = " ".join(f"{4 + n * 2} 0 R" for n in range(len(pages)))
    objects = [b"<< /Type /Catalog /Pages 2 0 R >>",
               f"<< /Type /Pages /Kids [{kids}] /Count {len(pages)} >>".encode(),
               b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>"]
    for number, lines in enumerate(pages):
        stream_ref = 5 + number * 2
        objects.append(f"<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 3 0 R >> >> /Contents {stream_ref} 0 R >>".encode())
        stream = b"BT /F1 20 Tf 45 775 Td (" + literal(title) + b") Tj /F1 10 Tf 0 -27 Td 17 TL\n"
        for line in ["AlQoud Gifts", "", *lines]:
            stream += b"(" + literal(line) + b") Tj T*\n"
        stream += b"ET\n"
        objects.append(f"<< /Length {len(stream)} >>\nstream\n".encode() + stream + b"endstream")
    pdf = bytearray(b"%PDF-1.4\n")
    offsets = []
    for index, obj in enumerate(objects, 1):
        offsets.append(len(pdf))
        pdf.extend(f"{index} 0 obj\n".encode() + obj + b"\nendobj\n")
    start = len(pdf)
    pdf.extend(f"xref\n0 {len(objects) + 1}\n0000000000 65535 f \n".encode())
    for offset in offsets:
        pdf.extend(f"{offset:010} 00000 n \n".encode())
    pdf.extend(f"trailer\n<< /Size {len(objects) + 1} /Root 1 0 R >>\nstartxref\n{start}\n%%EOF\n".encode())
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(pdf)
