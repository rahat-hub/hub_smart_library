import 'package:flutter/material.dart';
import '../../../models/book_model.dart';

class BookCoverWidget extends StatelessWidget {
  final BookModel? book;
  final BookCoverStyle? style;
  final double? width;
  final double? height;
  final double borderRadius;
  final bool isThumbnail;
  final bool isCompact;

  const BookCoverWidget({
    super.key,
    this.book,
    this.style,
    this.width,
    this.height,
    this.borderRadius = 12.0,
    this.isThumbnail = false,
    this.isCompact = false,
  });

  BookCoverStyle get activeStyle =>
      style ?? book?.coverStyle ?? BookCoverStyle.algorithmsClrs;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: _getBgColor(),
          boxShadow: isThumbnail
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
        ),
        child: Stack(
          children: [
            // Background Artwork
            Positioned.fill(
              child: ClipRect(
                child: _buildArtwork(),
              ),
            ),

            // Left book spine gradient effect
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: isThumbnail ? 4 : 8,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.28),
                      Colors.black.withValues(alpha: 0.05),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getBgColor() {
    switch (activeStyle) {
      case BookCoverStyle.dataIntensive:
        return const Color(0xFF0F2648);
      case BookCoverStyle.deepLearning:
        return const Color(0xFFF2ECE1);
      case BookCoverStyle.microservices:
        return const Color(0xFF1E2838);
      case BookCoverStyle.algorithms:
        return const Color(0xFF13366C);
      case BookCoverStyle.cleanCode:
        return const Color(0xFFF9FAFB);
      case BookCoverStyle.artificialIntelligence:
        return const Color(0xFF0D2146);
      case BookCoverStyle.databaseSystems:
        return const Color(0xFFF1F5F9);
      case BookCoverStyle.pythonDataStructures:
        return const Color(0xFF132F5C);
      case BookCoverStyle.networkingKurose:
        return const Color(0xFF1B3B6F);
      case BookCoverStyle.operatingSystemsDino:
        return const Color(0xFF1B4965);
      case BookCoverStyle.discreteMathRosen:
        return const Color(0xFFF1F5F9);
      case BookCoverStyle.algorithmsClrs:
        return const Color(0xFF13366C);
      default:
        return _themedCoverSpecs[activeStyle]?.bgStart ?? const Color(0xFF13366C);
    }
  }

  Widget _buildArtwork() {
    switch (activeStyle) {
      case BookCoverStyle.dataIntensive:
        return _buildDataIntensiveCover();
      case BookCoverStyle.deepLearning:
        return _buildDeepLearningCover();
      case BookCoverStyle.microservices:
        return _buildMicroservicesCover();
      case BookCoverStyle.algorithms:
        return _buildAlgorithmsCover();
      case BookCoverStyle.cleanCode:
        return _buildCleanCodeCover();
      case BookCoverStyle.artificialIntelligence:
        return _buildAICover();
      case BookCoverStyle.databaseSystems:
        return _buildDatabaseCover();
      case BookCoverStyle.pythonDataStructures:
        return _buildPythonDataStructuresCover();
      case BookCoverStyle.networkingKurose:
        return _buildNetworkingKuroseCover();
      case BookCoverStyle.operatingSystemsDino:
        return _buildOperatingSystemsCover();
      case BookCoverStyle.discreteMathRosen:
        return _buildDiscreteMathCover();
      case BookCoverStyle.algorithmsClrs:
        return _buildAlgorithmsCover();
      default:
        final spec = _themedCoverSpecs[activeStyle];
        if (spec != null) {
          return _buildThemedCover(spec);
        }
        return _buildAlgorithmsCover();
    }
  }

  // 1. Designing Data-Intensive Applications (O'Reilly Blue Network Mesh)
  Widget _buildDataIntensiveCover() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0A1B38),
            Color(0xFF0F325E),
            Color(0xFF061A34),
          ],
        ),
      ),
      padding: EdgeInsets.all(isThumbnail ? 5 : isCompact ? 8 : 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top O'Reilly style title
          Text(
            'Designing\nData-Intensive\nApplications',
            style: TextStyle(
              color: Colors.white,
              fontSize: isThumbnail ? 6.5 : isCompact ? 10.0 : 13.5,
              fontWeight: FontWeight.w800,
              height: 1.15,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          if (!isThumbnail && !isCompact) ...[
            const SizedBox(height: 6),
            const Text(
              'THE BIG IDEAS BEHIND RELIABLE,\nSCALABLE, AND MAINTAINABLE SYSTEMS',
              style: TextStyle(
                color: Color(0xFF7DD3FC),
                fontSize: 7,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.4,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const Spacer(),
          // Center Network nodes graphic
          Center(
            child: Icon(
              Icons.hub_outlined,
              size: isThumbnail ? 16 : isCompact ? 28 : 48,
              color: const Color(0xFF38BDF8).withValues(alpha: 0.8),
            ),
          ),
          const Spacer(),
          Text(
            'Martin Kleppmann',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: isThumbnail ? 5.5 : isCompact ? 8.0 : 10,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 2. Deep Learning with Python (Manning beige/cream cover)
  Widget _buildDeepLearningCover() {
    return Container(
      color: const Color(0xFFFAF7F2),
      padding: EdgeInsets.all(isThumbnail ? 5 : isCompact ? 8 : 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isThumbnail && !isCompact)
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE11D48),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 4),
                const Text(
                  'MANNING',
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF334155),
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          if (!isThumbnail && !isCompact) const SizedBox(height: 8),
          Text(
            'DEEP\nLEARNING',
            style: TextStyle(
              color: const Color(0xFF0F172A),
              fontSize: isThumbnail ? 7 : isCompact ? 10.5 : 13.5,
              fontWeight: FontWeight.w900,
              height: 1.1,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (!isThumbnail) ...[
            SizedBox(height: isCompact ? 2 : 4),
            Text(
              'SECOND EDITION',
              style: TextStyle(
                color: const Color(0xFF2563EB),
                fontSize: isCompact ? 6.5 : 7.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          const Spacer(),
          Center(
            child: Container(
              padding: EdgeInsets.all(isThumbnail ? 3 : isCompact ? 5 : 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF1E9DB),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(
                Icons.psychology_rounded,
                size: isThumbnail ? 16 : isCompact ? 26 : 42,
                color: const Color(0xFF475569),
              ),
            ),
          ),
          const Spacer(),
          Text(
            'François Chollet',
            style: TextStyle(
              color: const Color(0xFF334155),
              fontSize: isThumbnail ? 5.5 : isCompact ? 8.0 : 10,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 3. Microservices Patterns (Dark navy Manning cover)
  Widget _buildMicroservicesCover() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF1E293B),
            Color(0xFF0F172A),
          ],
        ),
      ),
      padding: EdgeInsets.all(isThumbnail ? 5 : isCompact ? 8 : 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'MICROSERVICES\nPATTERNS',
            style: TextStyle(
              color: Colors.white,
              fontSize: isThumbnail ? 6.5 : isCompact ? 10.0 : 13.5,
              fontWeight: FontWeight.w900,
              height: 1.15,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (!isThumbnail && !isCompact) ...[
            const SizedBox(height: 4),
            const Text(
              'WITH EXAMPLES IN JAVA',
              style: TextStyle(
                color: Color(0xFFFBBF24),
                fontSize: 7.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          const Spacer(),
          Center(
            child: Icon(
              Icons.lan_outlined,
              size: isThumbnail ? 16 : isCompact ? 28 : 44,
              color: const Color(0xFF38BDF8),
            ),
          ),
          const Spacer(),
          Text(
            'Chris Richardson',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: isThumbnail ? 5.5 : isCompact ? 8.0 : 10,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 4. Introduction to Algorithms (CLRS)
  Widget _buildAlgorithmsCover() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF173D7A),
            Color(0xFF0B2147),
          ],
        ),
      ),
      padding: EdgeInsets.all(isThumbnail ? 5 : 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Introduction to\nAlgorithms',
            style: TextStyle(
              color: Colors.white,
              fontSize: isThumbnail ? 6.5 : 12,
              fontWeight: FontWeight.w800,
              height: 1.15,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Center(
            child: Icon(
              Icons.account_tree_outlined,
              size: isThumbnail ? 16 : 36,
              color: const Color(0xFF67E8F9),
            ),
          ),
          const Spacer(),
          Text(
            'CLRS',
            style: TextStyle(
              color: const Color(0xFFBAE6FD),
              fontSize: isThumbnail ? 5.5 : 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 5. Clean Code
  Widget _buildCleanCodeCover() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      padding: EdgeInsets.all(isThumbnail ? 4 : 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isThumbnail) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              color: const Color(0xFF0284C7),
              child: const Text(
                'A HANDBOOK OF AGILE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 6,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 6),
          ],
          Text(
            'Clean Code',
            style: TextStyle(
              color: const Color(0xFF0F172A),
              fontSize: isThumbnail ? 7.5 : 14,
              fontWeight: FontWeight.w900,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Center(
            child: Container(
              width: isThumbnail ? 16 : 36,
              height: isThumbnail ? 16 : 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF0284C7),
                  width: isThumbnail ? 1.5 : 2,
                ),
              ),
              child: Icon(
                Icons.check_rounded,
                size: isThumbnail ? 11 : 16,
                color: const Color(0xFF0284C7),
              ),
            ),
          ),
          const Spacer(),
          Text(
            'Robert C. Martin',
            style: TextStyle(
              color: const Color(0xFF475569),
              fontSize: isThumbnail ? 5.5 : 9,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 6. Artificial Intelligence: A Modern Approach
  Widget _buildAICover() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0C1F3F),
            Color(0xFF1E3A8A),
          ],
        ),
      ),
      padding: EdgeInsets.all(isThumbnail ? 4 : 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ARTIFICIAL\nINTELLIGENCE',
            style: TextStyle(
              color: Colors.white,
              fontSize: isThumbnail ? 6.5 : 12,
              fontWeight: FontWeight.w900,
              height: 1.1,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Center(
            child: Icon(
              Icons.smart_toy_outlined,
              size: isThumbnail ? 16 : 36,
              color: const Color(0xFFF472B6),
            ),
          ),
          const Spacer(),
          Text(
            'Russell & Norvig',
            style: TextStyle(
              color: const Color(0xFFE2E8F0),
              fontSize: isThumbnail ? 5.5 : 9,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 7. Principles of Database Systems
  Widget _buildDatabaseCover() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      padding: EdgeInsets.all(isThumbnail ? 4 : 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isThumbnail ? 'DATABASE\nSYSTEMS' : 'DATABASE\nSYSTEM\nCONCEPTS',
            style: TextStyle(
              color: const Color(0xFF1E293B),
              fontSize: isThumbnail ? 6.5 : 11,
              fontWeight: FontWeight.w900,
              height: 1.1,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Center(
            child: Icon(
              Icons.storage_rounded,
              size: isThumbnail ? 16 : 36,
              color: const Color(0xFF0D9488),
            ),
          ),
          const Spacer(),
          Text(
            'Silberschatz',
            style: TextStyle(
              color: const Color(0xFF64748B),
              fontSize: isThumbnail ? 5.5 : 9,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 8. Data Structures & Algorithms in Python (Wiley Edition)
  Widget _buildPythonDataStructuresCover() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0F2A52),
            Color(0xFF163E75),
            Color(0xFF0D2342),
          ],
        ),
      ),
      padding: EdgeInsets.all(isThumbnail ? 5 : 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            isThumbnail ? 'DATA STRUCTURES\nIN PYTHON' : 'DATA STRUCTURES\nAND ALGORITHMS\nIN PYTHON',
            style: TextStyle(
              color: Colors.white,
              fontSize: isThumbnail ? 6.5 : 11.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.3,
              height: 1.15,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (!isThumbnail) ...[
            const SizedBox(height: 4),
            const Text(
              'Michael T. Goodrich\nRoberto Tamassia',
              style: TextStyle(
                color: Color(0xFF93C5FD),
                fontSize: 7,
                fontWeight: FontWeight.w500,
                height: 1.1,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const Spacer(),
          // Geodesic / Polygonal Network Mesh Graphic
          Center(
            child: Icon(
              Icons.blur_on_rounded,
              size: isThumbnail ? 16 : 42,
              color: const Color(0xFF38BDF8).withValues(alpha: 0.85),
            ),
          ),
          const Spacer(),
          // Bottom Wiley / Logo line
          if (!isThumbnail)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'WILEY',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: isThumbnail ? 5 : 8,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.0,
                  ),
                ),
                Icon(
                  Icons.code_rounded,
                  size: isThumbnail ? 8 : 12,
                  color: const Color(0xFF67E8F9),
                ),
              ],
            )
          else
            Text(
              'Goodrich',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 5.5,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
        ],
      ),
    );
  }

  // 9. Computer Networking: A Top-Down Approach (Kurose & Ross)
  Widget _buildNetworkingKuroseCover() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFE2E8F0),
            Color(0xFF1E3A8A),
            Color(0xFF0F172A),
          ],
          stops: [0.0, 0.35, 1.0],
        ),
      ),
      padding: EdgeInsets.all(isThumbnail ? 5 : 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isThumbnail) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1.5),
              color: const Color(0xFF0284C7),
              child: const Text(
                'SEVENTH EDITION',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 6,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 4),
          ],
          Text(
            'COMPUTER\nNETWORKING',
            style: TextStyle(
              color: Colors.white,
              fontSize: isThumbnail ? 6.5 : 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.3,
              height: 1.1,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Center(
            child: Icon(
              Icons.language_rounded,
              size: isThumbnail ? 16 : 38,
              color: const Color(0xFF38BDF8),
            ),
          ),
          const Spacer(),
          Text(
            'Kurose & Ross',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: isThumbnail ? 5.5 : 8,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 10. Operating System Concepts (Silberschatz Dinosaur Book)
  Widget _buildOperatingSystemsCover() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1E3A5F),
            Color(0xFF0F2537),
          ],
        ),
      ),
      padding: EdgeInsets.all(isThumbnail ? 5 : 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isThumbnail ? 'OPERATING\nSYSTEMS' : 'OPERATING\nSYSTEM\nCONCEPTS',
            style: TextStyle(
              color: Colors.white,
              fontSize: isThumbnail ? 6.5 : 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.2,
              height: 1.1,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (!isThumbnail) ...[
            const SizedBox(height: 4),
            const Text(
              'Tenth Edition',
              style: TextStyle(
                color: Color(0xFF38BDF8),
                fontSize: 7,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const Spacer(),
          Center(
            child: Icon(
              Icons.pets_rounded,
              size: isThumbnail ? 16 : 34,
              color: const Color(0xFFFBBF24).withValues(alpha: 0.85),
            ),
          ),
          const Spacer(),
          Text(
            'Silberschatz',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: isThumbnail ? 5.5 : 8,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 11. Discrete Mathematics and Its Applications (Kenneth H. Rosen)
  Widget _buildDiscreteMathCover() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      padding: EdgeInsets.all(isThumbnail ? 5 : 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isThumbnail ? 'DISCRETE\nMATH' : 'DISCRETE\nMATHEMATICS',
            style: TextStyle(
              color: const Color(0xFF0F172A),
              fontSize: isThumbnail ? 6.5 : 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.2,
              height: 1.1,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (!isThumbnail) ...[
            const SizedBox(height: 4),
            const Text(
              '& ITS APPLICATIONS',
              style: TextStyle(
                color: Color(0xFF0284C7),
                fontSize: 7,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          const Spacer(),
          Center(
            child: Icon(
              Icons.polyline_rounded,
              size: isThumbnail ? 16 : 36,
              color: const Color(0xFF64748B),
            ),
          ),
          const Spacer(),
          Text(
            'Rosen',
            style: TextStyle(
              color: const Color(0xFF334155),
              fontSize: isThumbnail ? 5.5 : 8,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  static const Map<BookCoverStyle, _BookCoverSpec> _themedCoverSpecs = {
    BookCoverStyle.electricCircuits: _BookCoverSpec(
      shortTitle: 'ELECTRIC\nCIRCUITS',
      fullTitle: 'FUNDAMENTALS OF\nELECTRIC CIRCUITS',
      subtitle: 'ALEXANDER • SADIKU',
      author: 'Alexander & Sadiku',
      bgStart: Color(0xFF0F3D3E),
      bgEnd: Color(0xFF0A2426),
      accentColor: Color(0xFF2DD4BF),
      icon: Icons.electrical_services_rounded,
    ),
    BookCoverStyle.microelectronicCircuits: _BookCoverSpec(
      shortTitle: 'MICRO\nELECTRONICS',
      fullTitle: 'MICROELECTRONIC\nCIRCUITS',
      subtitle: 'SEDRA • SMITH',
      author: 'Sedra & Smith',
      bgStart: Color(0xFF1E3A8A),
      bgEnd: Color(0xFF0F172A),
      accentColor: Color(0xFF60A5FA),
      icon: Icons.memory_rounded,
    ),
    BookCoverStyle.powerSystemAnalysis: _BookCoverSpec(
      shortTitle: 'POWER\nSYSTEMS',
      fullTitle: 'POWER SYSTEM\nANALYSIS',
      subtitle: 'GRAINGER • STEVENSON',
      author: 'Grainger & Stevenson',
      bgStart: Color(0xFF312E81),
      bgEnd: Color(0xFF1E1B4B),
      accentColor: Color(0xFFA5B4FC),
      icon: Icons.bolt_rounded,
    ),
    BookCoverStyle.electricMachinery: _BookCoverSpec(
      shortTitle: 'ELECTRIC\nMACHINERY',
      fullTitle: 'ELECTRIC MACHINERY\nFUNDAMENTALS',
      subtitle: 'STEPHEN J. CHAPMAN',
      author: 'S. J. Chapman',
      bgStart: Color(0xFF134E4A),
      bgEnd: Color(0xFF042F2E),
      accentColor: Color(0xFF5EEAD4),
      icon: Icons.settings_input_component_rounded,
    ),
    BookCoverStyle.signalsAndSystems: _BookCoverSpec(
      shortTitle: 'SIGNALS &\nSYSTEMS',
      fullTitle: 'SIGNALS AND\nSYSTEMS',
      subtitle: 'OPPENHEIM • WILLSKY',
      author: 'Oppenheim & Willsky',
      bgStart: Color(0xFF0C4A6E),
      bgEnd: Color(0xFF082F49),
      accentColor: Color(0xFF38BDF8),
      icon: Icons.graphic_eq_rounded,
    ),
    BookCoverStyle.financialAccounting: _BookCoverSpec(
      shortTitle: 'FINANCIAL\nACCOUNTING',
      fullTitle: 'PRINCIPLES OF\nFINANCIAL ACCOUNTING',
      subtitle: 'WEYGANDT • KIMMEL',
      author: 'Weygandt & Kimmel',
      bgStart: Color(0xFF3F2E18),
      bgEnd: Color(0xFF1F160A),
      accentColor: Color(0xFFFBBF24),
      icon: Icons.account_balance_wallet_outlined,
    ),
    BookCoverStyle.corporateFinance: _BookCoverSpec(
      shortTitle: 'CORPORATE\nFINANCE',
      fullTitle: 'PRINCIPLES OF\nCORPORATE FINANCE',
      subtitle: 'BREALEY • MYERS • ALLEN',
      author: 'Brealey & Myers',
      bgStart: Color(0xFF14532D),
      bgEnd: Color(0xFF052E16),
      accentColor: Color(0xFF4ADE80),
      icon: Icons.trending_up_rounded,
    ),
    BookCoverStyle.principlesOfMarketing: _BookCoverSpec(
      shortTitle: 'MARKETING\nPRINCIPLES',
      fullTitle: 'PRINCIPLES OF\nMARKETING',
      subtitle: 'KOTLER • ARMSTRONG',
      author: 'Philip Kotler',
      bgStart: Color(0xFF7C2D12),
      bgEnd: Color(0xFF431407),
      accentColor: Color(0xFFFB923C),
      icon: Icons.campaign_rounded,
    ),
    BookCoverStyle.managementRobbins: _BookCoverSpec(
      shortTitle: 'MANAGE-\nMENT',
      fullTitle: 'MANAGEMENT\nGLOBAL EDITION',
      subtitle: 'ROBBINS • COULTER',
      author: 'Robbins & Coulter',
      bgStart: Color(0xFF4C1D95),
      bgEnd: Color(0xFF2E1065),
      accentColor: Color(0xFFC084FC),
      icon: Icons.groups_rounded,
    ),
    BookCoverStyle.principlesOfEconomics: _BookCoverSpec(
      shortTitle: 'ECONO-\nMICS',
      fullTitle: 'PRINCIPLES OF\nECONOMICS',
      subtitle: 'N. GREGORY MANKIW',
      author: 'N. Gregory Mankiw',
      bgStart: Color(0xFF1E293B),
      bgEnd: Color(0xFF0F172A),
      accentColor: Color(0xFF94A3B8),
      icon: Icons.pie_chart_outline_rounded,
    ),
  };

  Widget _buildThemedCover(_BookCoverSpec spec) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [spec.bgStart, spec.bgEnd],
        ),
      ),
      padding: EdgeInsets.all(isThumbnail ? 4 : isCompact ? 8 : 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isThumbnail ? spec.shortTitle : spec.fullTitle,
            style: TextStyle(
              color: Colors.white,
              fontSize: isThumbnail ? 6.0 : isCompact ? 9.5 : 12.0,
              fontWeight: FontWeight.w800,
              height: 1.12,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (!isThumbnail && !isCompact) ...[
            const SizedBox(height: 5),
            Text(
              spec.subtitle,
              style: TextStyle(
                color: spec.accentColor,
                fontSize: 7.0,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const Spacer(),
          Center(
            child: Icon(
              spec.icon,
              size: isThumbnail ? 15 : isCompact ? 26 : 40,
              color: spec.accentColor,
            ),
          ),
          const Spacer(),
          Text(
            spec.author,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: isThumbnail ? 5.0 : isCompact ? 7.5 : 9.5,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _BookCoverSpec {
  final String shortTitle;
  final String fullTitle;
  final String subtitle;
  final String author;
  final Color bgStart;
  final Color bgEnd;
  final Color accentColor;
  final IconData icon;

  const _BookCoverSpec({
    required this.shortTitle,
    required this.fullTitle,
    required this.subtitle,
    required this.author,
    required this.bgStart,
    required this.bgEnd,
    required this.accentColor,
    required this.icon,
  });
}
